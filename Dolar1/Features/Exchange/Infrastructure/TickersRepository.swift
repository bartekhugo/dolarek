//
//  TickersRepository.swift
//  Dolar1
//
//  Created by Bartek Hugo on 11/6/26.
//

import Foundation

protocol TickersRepository {
    func supportedCurrencies() async throws -> [Currency]
    func tickers(for currencies: [Currency]) async throws -> [Ticker]
    func ticker(for currency: Currency) async throws -> Ticker
}

protocol TickersDataSource {
    func supportedCurrencies() async -> [CurrencyCodeDTO]
    func saveSupportedCurrencies(_ currencies: [CurrencyCodeDTO]) async
}

final class DefaultTickersRepository: TickersRepository {
    private let remote: TickersService
    private let local: TickersDataSource
    private let seed: TickersSeedDataSource
    
    init(remote: TickersService,
         local: TickersDataSource,
         seed: TickersSeedDataSource) {
        self.remote = remote
        self.local = local
        self.seed = seed
    }

    func supportedCurrencies() async -> [Currency] {
        let dtos: [CurrencyCodeDTO]

        do {
            dtos = try await remote.supportedCurrencies()
            await local.saveSupportedCurrencies(dtos)
        } catch {
            let cached = await local.supportedCurrencies()
            if cached.isEmpty {
                dtos = seed.supportedCurrencies()
            } else {
                dtos = cached
            }
        }

        return dtos.map(Currency.init)
    }
    
    func tickers(for currencies: [Currency]) async throws -> [Ticker] {
        let currencyDTOs = currencies.map(\.dto)
        let dtos = try await remote.usdcTickers(for: currencyDTOs)
        return try dtos.map(Ticker.init)
    }

    func ticker(for currency: Currency) async throws -> Ticker {
        try await tickers(for: [currency]).first!
    }
}

final class FileTickersDataSource: TickersDataSource {
    private let fileURL: URL
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()
    
    init(fileName: String = "tickers_cache.json") {
        let documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        self.fileURL = documents.appendingPathComponent(fileName)
    }
        
    func supportedCurrencies() async -> [CurrencyCodeDTO] {
        guard FileManager.default.fileExists(atPath: fileURL.path) else {
            return []
        }
        
        do {
            let data = try Data(contentsOf: fileURL)
            return try decoder.decode([CurrencyCodeDTO].self, from: data)
        } catch {
            return []
        }
    }
    
    func saveSupportedCurrencies(_ currencies: [CurrencyCodeDTO]) async {
        do {
            let data = try encoder.encode(currencies)
            try data.write(to: fileURL, options: [.atomic])
        } catch {
        }
    }

}

protocol TickersSeedDataSource {
    func supportedCurrencies() -> [CurrencyCodeDTO]
}

final class BundleTickersSeedDataSource: TickersSeedDataSource {

    func supportedCurrencies() -> [CurrencyCodeDTO] {
        guard let url = Bundle.main.url(forResource: "currencies_seed", withExtension: "json") else {
            return []
        }

        do {
            let data = try Data(contentsOf: url)
            return try JSONDecoder().decode([CurrencyCodeDTO].self, from: data)
        } catch {
            return []
        }
    }
}

enum MappingError: Error {
    case invalidDTO
}
