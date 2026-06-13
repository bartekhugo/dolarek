//
//  ExchangeReducer.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

import Foundation

struct ExchangeReducer {

    mutating func reduce(state: inout ExchangeState,
                         action: ExchangeAction) -> [ExchangeEffect] {

        switch action {

        case .onAppear:

            state.isLoading = true

            return [
                .loadCurrencies,
                .detectLocaleCurrency
            ]

        case .selectCurrencySelected:
            
            state.presentedSheet = .currencySelection(.init(currencies: state.currencies,
                                                            selectedCurrency: state.selectedCurrency))
            
            return [
                .showCurrencySelector
            ]
            
        case .currencySheetDismissed:
            
            state.presentedSheet = nil
            
            return [
            ]
            
        case .currenciesLoaded(let currencies):

            state.currencies = currencies

            if state.selectedCurrency.map({ !currencies.contains($0) }) ?? true {
                state.selectedCurrency = currencies.first
            }

            return [
                .loadTickers(currencies)
            ]

        case .currencySelected(let currency):

            state.selectedCurrency = currency
            state.presentedSheet = nil

            state.ticker = state.tickers.first {
                $0.pair.quote == currency
            }

            return [
                .recalculate
            ]

        case .tickersLoaded(let tickers):

            state.tickers = tickers
            state.isLoading = false
            
            state.ticker = tickers.first {
                $0.pair.quote == state.selectedCurrency
            }

            return [
                .recalculate
            ]

        case .baseAmountChanged(let amount):
            state.lastEditedField = .base
            state.baseAmount = amount

            return [
                .recalculate
            ]

        case .quoteAmountChanged(let amount):
            state.lastEditedField = .quote
            state.quoteAmount = amount

            return [
                .recalculate
            ]

        case .directionToggled:

            state.direction = state.direction.toggled

            return [
                .recalculate
            ]

        case .failed(let message):

            state.error = message

            return [
            ]
        case .recalculated(let result):

            state.rate = result.rate

            if result.fieldType == .base {
                state.baseAmount = result.amount
            } else {
                state.quoteAmount = result.amount
            }

            state.error = nil

            return []
        }
    }
}
