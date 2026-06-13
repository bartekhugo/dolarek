//
//  CurrencyInputView.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

import SwiftUI
import FlagsKit

struct CurrencyInputView: View {
    
    @Binding var amount: Decimal
    let currency: Currency
    var isEditable: Bool
    let currencyAction: (() -> Void)? 
    
    private var flagCountryCode: String { Country.countryCode(fromCurrencyCode: currency.code)! }
    
    var body: some View {
        HStack(spacing: Spacing.md) {
            
            Button {
                currencyAction?()
            } label: {
                HStack(alignment: .center, spacing: Spacing.xs) {
                    FlagView(countryCode: flagCountryCode, style: .circle)
                        .frame(width: 16, height: 16)
                    
                    Text(currency.id)
                        .font(.condensedBold(FontSize.content))
                        .foregroundColor(.primary)
                    
                    if currencyAction != nil {
                        Image(systemName: "chevron.down")
                            .font(.condensedBold(FontSize.content))
                            .foregroundColor(.primary)
                    }
                }
            }
            .disabled(currencyAction == nil)
            
            Spacer()
            
            TextField(
                "Amount",
                value: $amount,
                format: .currency(code: currency.code)
            )
            .disabled(!isEditable)
            .lineLimit(1)
            .multilineTextAlignment(.trailing)
            .font(.condensedBold(FontSize.content))
            .keyboardType(.decimalPad)
            .textInputAutocapitalization(.never)
            .disableAutocorrection(true)
            
        }
        .padding(.horizontal, Spacing.md)
        .padding(.vertical, Spacing.lg)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(
            RoundedRectangle(
                cornerRadius: CornerRadius.lg,
                style: .continuous
            )
        )
    }
}

