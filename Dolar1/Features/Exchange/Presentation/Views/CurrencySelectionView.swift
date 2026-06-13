//
//  CurrencySelectionView.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

import SwiftUI

struct CurrencySelectionView: View {
    
    let currencies: [Currency]
    let selectedCurrency: Currency?
    let action: (Currency) -> Void
    
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        
        VStack(spacing: 0) {
            
            header
            
            List(currencies, id: \.self) { currency in
                CurrencyRow(currency: currency,
                            isSelected: currency == selectedCurrency) {
                    action(currency)
                }
                .listRowSeparator(.hidden)
                .listRowBackground(Color(.secondarySystemGroupedBackground))
                .listRowInsets(.horizontal, Spacing.md)
                .listRowInsets(.vertical, Spacing.sm)
            }
            .scrollBounceBehavior(.basedOnSize)
        }
        .background(Color(.systemGroupedBackground))
    }
    
    // MARK: - Header
    
    var header: some View {
        
        HStack {
            
            Text("Choose currency")
                .font(.condensedBold(FontSize.title))
            
            Spacer()
            
            Button {
                dismiss()
            } label: {
                Image(systemName: "xmark")
                    .font(.system(size: 24))
            }
            .frame(width: 32, height: 32)
            .tint(.primary)
        }
        .padding(.horizontal, Spacing.md)
        .padding(.top, Spacing.xl)
    }
}

#Preview {
    CurrencySelectionView(currencies: [Currency(code: "USD"), Currency(code: "PLN"), Currency(code: "EUR")],
                          selectedCurrency: Currency(code: "PLN"), action: { _ in })
}
