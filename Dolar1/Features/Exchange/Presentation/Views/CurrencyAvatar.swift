//
//  CurrencyAvatar.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

import SwiftUI
import FlagsKit

struct CurrencyAvatar: View {
    
    let currency: Currency
    
    var body: some View {
        
        RoundedRectangle(cornerRadius: CornerRadius.sm)
            .fill(Color(.systemGroupedBackground))
            .frame(width: 40, height: 40)
            .overlay {
                if let countryCode = Country.countryCode(fromCurrencyCode: currency.code) {
                    FlagView(
                        countryCode: countryCode,
                        style: .circle
                    )
                    .frame(width: 28, height: 28)
                }
            }
    }
}
