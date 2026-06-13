//
//  ExchangeStore.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

import Foundation
import Combine

@MainActor
final class ExchangeStore:
    ObservableObject {

    @Published private(set) var state: ExchangeState

    private var reducer = ExchangeReducer()
    private let loadCurrencies: LoadCurrenciesUseCase
    private let loadTickers: LoadTickersUseCase
    private let calculate: CalculateExchangeUseCase
    private let detectCurrency: DetectLocalCurrencyUseCase
    private let polling = PollingService()

    init(loadCurrencies: LoadCurrenciesUseCase,
         loadTickers: LoadTickersUseCase,
         calculate: CalculateExchangeUseCase,
         detectCurrency: DetectLocalCurrencyUseCase,
         initialState: ExchangeState) {
        self.loadCurrencies = loadCurrencies
        self.loadTickers = loadTickers
        self.calculate = calculate
        self.detectCurrency = detectCurrency
        self.state = initialState
    }

    func send(_ action: ExchangeAction) {
        let effects = reducer.reduce(state: &state, action: action)
        run(effects)
    }

    private func run(_ effects: [ExchangeEffect]) {
        for effect in effects {
            switch effect {
                
            case .loadCurrencies:
                
                Task {
                    do {
                        let currencies = try await loadCurrencies.execute()
                        send(.currenciesLoaded(currencies))
                    } catch {
                        send(.failed(error.localizedDescription))
                    }
                }

            case .loadTickers(let currencies):
                
                polling.start {
                    try await self.loadTickers.execute(currencies: currencies)
                } onUpdate: { tickers in
                    self.send(.tickersLoaded(tickers))
                }

            case .recalculate:
                
                recalculate()
                
            case .detectLocaleCurrency:
                
                if let localCurrency = self.detectCurrency.execute() {
                    self.send(.currencySelected(localCurrency))
                }
            
            case .showCurrencySelector:
                
                recalculate()
            }
        }
    }

    private func recalculate() {
        Task {
            guard let ticker = state.ticker else { return }

            let inputAmount = state.lastEditedField == .base
                ? state.baseAmount
                : state.quoteAmount

            let result = calculate.calculate(
                input: .init(amount: inputAmount,
                             fieldType: state.lastEditedField),
                ticker: ticker,
                direction: state.direction
            )

            switch result {
            case .success(let value):
                send(.recalculated(value))
            case .unavailable:
                send(.failed("Rate unavailable"))
            }
        }
    }
}

