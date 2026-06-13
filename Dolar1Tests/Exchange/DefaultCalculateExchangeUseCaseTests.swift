//
//  DefaultCalculateExchangeUseCaseTests.swift
//  Dolar1
//
//  Created by Bartek Hugo on 14/6/26.
//

import Testing
import Foundation

@testable import Dolar1

extension Ticker {
    static let mock = Ticker(
        pair: .init(base: Currency(code: "USD"),
                    quote: Currency(code: "EUR")),
        ask: 2,
        bid: 4,
        date: Date()
    )
}

@Suite
struct DefaultCalculateExchangeUseCaseTests {
    
    // MARK: - Integration
    
    @Test(arguments: [
        (ExchangeDirection.quoteToBase, Decimal(2), Decimal(200), ExchangeInput(amount: 100, isBase: true)),
        (ExchangeDirection.quoteToBase, Decimal(2), Decimal(50), ExchangeInput(amount: 100, isBase: false)),
        (ExchangeDirection.baseToQuote, Decimal(4), Decimal(400), ExchangeInput(amount: 100, isBase: true)),
        (ExchangeDirection.baseToQuote, Decimal(4), Decimal(25), ExchangeInput(amount: 100, isBase: false))
    ])
    func rate_selection(direction: ExchangeDirection, expectedRate: Decimal, expectedAmount: Decimal, input: ExchangeInput) {

        let ticker = Ticker.mock

        let sut = DefaultCalculateExchangeUseCase()

        let result = sut.calculate(
            input: input,
            ticker: ticker,
            direction: direction
        )

        guard case let .success(value) = result else {
            Issue.record("Expected success")
            return
        }

        #expect(value.rate == expectedRate)
        #expect(value.amount == expectedAmount)
    }
}
