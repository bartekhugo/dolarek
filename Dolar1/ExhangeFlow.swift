//
//  ExhangeFlow.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

import SwiftUI

struct ExhangeFlow: View {

    typealias Dependencies = TickerRepositoryProviding

    private let store: ExchangeStore

    init(dependencies: Dependencies) {
        self.store = ExchangeStore(
            loadCurrencies: DefaultLoadCurrenciesUseCase(repository: dependencies.tickerRepository),
            loadTickers: DefaultLoadTickersUseCase(repository: dependencies.tickerRepository),
            calculate: DefaultCalculateExchangeUseCase(),
            detectCurrency: DefaultDetectLocalCurrencyUseCase(),
            initialState: ExchangeState(
                baseCurrency: Currency(id: "USDc", code: "USD")
            )
        )
    }

    var body: some View {
        ExchangeView(store: store)
    }
}
