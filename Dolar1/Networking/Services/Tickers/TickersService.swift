//
//  TickersService.swift
//  Dolar1
//
//  Created by Bartek Hugo on 11/6/26.
//

import Foundation

protocol TickersService {
    func supportedCurrencies() async throws -> [CurrencyCodeDTO]
    func usdcTickers(for currencies: [CurrencyCodeDTO]) async throws -> [TickerDTO]
}

final class DefaultTickersService: TickersService {
    private let service: NetworkService
    
    init(service: NetworkService) {
        self.service = service
    }
    
    func supportedCurrencies() async throws -> [CurrencyCodeDTO] {
        try await service.send(TickersEndpoint.supportedCurrencies)
    }
    
    func usdcTickers(for currencies: [CurrencyCodeDTO]) async throws -> [TickerDTO] {
        try await service.send(TickersEndpoint.usdcTickers(currencies))
    }
}

extension DefaultTickersService {
    convenience init(baseURL: URL) {
        let mapper = BasicJSONMapper(decoder: JSONDecoder())
        let requestBuilder = URLRequestBuilder(baseURL: baseURL)
        let client = URLSessionHTTPClient()
        let service = DefaultNetworkService(httpClient: client,
                                            requestBuilder: requestBuilder,
                                            mapper: mapper)
        self.init(service: service)
    }
}
