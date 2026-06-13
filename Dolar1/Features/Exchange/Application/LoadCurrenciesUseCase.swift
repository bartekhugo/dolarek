//
//  LoadCurrenciesUseCase.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

protocol LoadCurrenciesUseCase {
    func execute() async throws -> [Currency]
}

final class DefaultLoadCurrenciesUseCase: LoadCurrenciesUseCase {

    private let repository: TickersRepository

    init(repository: TickersRepository) {
        self.repository = repository
    }

    func execute() async throws -> [Currency] {
        try await repository.supportedCurrencies()
    }
}
