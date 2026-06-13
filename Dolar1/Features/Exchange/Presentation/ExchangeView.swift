//
//  ExchangeView.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

import SwiftUI

struct ExchangeView: View {

    @StateObject private var store: ExchangeStore

    init(store: ExchangeStore) {
        _store = StateObject(wrappedValue: store)
    }

    var body: some View {

        ZStack {

            Color(.systemGroupedBackground)
                .ignoresSafeArea()

            VStack(alignment: .leading, spacing: Spacing.lg) {

                Spacer()
                    .frame(height: 60)

                ExchangeHeaderView(
                    exchangeRateText: exchangeRateText,
                    errorText: store.state.error,
                    isLoading: store.state.isLoading
                )

                ExchangeInputsView(
                    baseCurrency: store.state.baseCurrency,
                    quoteCurrency: store.state.selectedCurrency ?? store.state.baseCurrency,
                    baseAmount: baseAmountBinding,
                    quoteAmount: quoteAmountBinding,
                    isDisabled: store.state.isLoading,
                    isEditable: store.state.error == nil,
                    direction: store.state.direction,
                    onSelectCurrency: {
                        store.send(.selectCurrencySelected)
                    },
                    onToggleDirection: {
                        store.send(.directionToggled)
                    }
                )

                Spacer()
            }
            .padding(Spacing.md)
        }
        .task {
            store.send(.onAppear)
        }
        .sheet(item: presentedSheetBinding) { sheet in

            switch sheet {

            case .currencySelection(let state):

                CurrencySelectionView(
                    currencies: state.currencies,
                    selectedCurrency: state.selectedCurrency
                ) { currency in
                    store.send(.currencySelected(currency))
                }
                .presentationDetents([.medium])
                .presentationDragIndicator(.visible)
            }
        }
    }
    
    private var exchangeRateText: String {
        var string = "1 \(store.state.baseCurrency.id) ="
        if let rate = store.state.rate,
           let code = store.state.selectedCurrency?.id {
            string += " \(rate) \(code)"
        }
        return string
    }
    
    var baseAmountBinding: Binding<Decimal> {
        Binding(
            get: { store.state.baseAmount },
            set: { store.send(.baseAmountChanged($0)) }
        )
    }
    
    var quoteAmountBinding: Binding<Decimal> {
        Binding(
            get: { store.state.quoteAmount },
            set: { store.send(.quoteAmountChanged($0)) }
        )
    }
    
    var presentedSheetBinding: Binding<ExchangeSheet?> {
        Binding(
            get: { store.state.presentedSheet },
            set: { _ in store.send(.currencySheetDismissed) }
        )
    }
}

#Preview {
    
    let repository = DefaultTickersRepository(
        remote: DefaultTickersService(baseURL: AppConfig.TickersApiUrl),
        local: FileTickersDataSource(),
        seed: BundleTickersSeedDataSource())
    
    ExchangeView(store: ExchangeStore(loadCurrencies: DefaultLoadCurrenciesUseCase(repository: repository), loadTickers: DefaultLoadTickersUseCase(repository: repository), calculate: DefaultCalculateExchangeUseCase(), detectCurrency: DefaultDetectLocalCurrencyUseCase(), initialState: ExchangeState(baseCurrency: Currency(id: "USDc", code: "USD"))))
}
