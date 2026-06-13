//
//  CalculateExchangeUseCase.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

import Foundation

enum ExchangeResultState {
    case success(ExchangeResult)
    case unavailable
}

struct ExchangeResult {
    let amount: Decimal
    let rate: Decimal
    let fieldType: FieldType
}

struct ExchangeInput {
    let amount: Decimal
    let fieldType: FieldType
}

protocol CalculateExchangeUseCase {
    func calculate(input: ExchangeInput,
                   ticker: Ticker,
                   direction: ExchangeDirection) -> ExchangeResultState
}

final class DefaultCalculateExchangeUseCase: CalculateExchangeUseCase {

    func calculate(input: ExchangeInput,
                    ticker: Ticker,
                    direction: ExchangeDirection) -> ExchangeResultState {

        let rate = direction == .baseToQuote ? ticker.bid : ticker.ask
        guard rate > 0 else { return .unavailable }

        let converted: Decimal

        if input.fieldType == .base {
            converted = input.amount * rate
        }
        else {
            converted = input.amount / rate
        }

        return .success(
            ExchangeResult(amount: converted, rate: rate, fieldType: input.fieldType.oposite)
        )
    }
}

