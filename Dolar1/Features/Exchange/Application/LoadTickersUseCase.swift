//
//  LoadTickersUseCase.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

protocol LoadTickersUseCase {
    func execute(currencies: [Currency]) async throws -> [Ticker]
}

final class DefaultLoadTickersUseCase: LoadTickersUseCase {

    private let repository: TickersRepository

    init(repository: TickersRepository) {
        self.repository = repository
    }

    func execute(currencies: [Currency]) async throws -> [Ticker] {
        try await repository.tickers(
            for: currencies
        )
    }
}
