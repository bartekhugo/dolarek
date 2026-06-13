//
//  CurrencyRow.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

import SwiftUI

struct CurrencyRow: View {
    
    let currency: Currency
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
            
        Button(action: action) {
            HStack(spacing: Spacing.xs) {
                
                CurrencyAvatar(currency: currency)
                
                Text(currency.code)
                    .font(.condensedBold(FontSize.subtitle))
                    .foregroundStyle(.primary)
                
                Spacer()
                
                SelectionIndicator(isSelected: isSelected)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}
