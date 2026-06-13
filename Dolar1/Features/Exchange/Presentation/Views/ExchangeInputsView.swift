//
//  ExchangeInputsView.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

import SwiftUI

struct ExchangeInputsView: View {

    let baseCurrency: Currency
    let quoteCurrency: Currency
    let baseAmount: Binding<Decimal>
    let quoteAmount: Binding<Decimal>
    let isDisabled: Bool
    let isEditable: Bool
    let direction: ExchangeDirection

    let onSelectCurrency: () -> Void
    let onToggleDirection: () -> Void

    var body: some View {

        ZStack {

            VStack(spacing: Spacing.md) {

                CurrencyInputView(
                    amount: baseAmount,
                    currency: baseCurrency,
                    isEditable: isEditable,
                    currencyAction: nil
                )

                CurrencyInputView(
                    amount: quoteAmount,
                    currency: quoteCurrency,
                    isEditable: isEditable,
                    currencyAction: onSelectCurrency
                )
            }
            .disabled(isDisabled)
            .opacity(isDisabled ? 0.5 : 1)

            ArrowButton(
                direction: direction == .baseToQuote ? .down : .up,
                action: onToggleDirection
            )
            .disabled(isDisabled)
        }
    }
}
