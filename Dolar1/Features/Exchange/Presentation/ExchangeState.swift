//
//  ExchangeState.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

import Foundation

struct ExchangeState {
    var direction: ExchangeDirection = .baseToQuote
    var lastEditedField: FieldType = .base
    var baseCurrency: Currency
    var presentedSheet: ExchangeSheet?
    var selectedCurrency: Currency?
    var currencies: [Currency] = []
    var tickers: [Ticker] = []
    var ticker: Ticker?
    var rate: Decimal?
    var baseAmount: Decimal = 0
    var quoteAmount: Decimal = 0
    var isLoading = false
    var error: String?
}

enum ExchangeSheet: Identifiable {
    case currencySelection(CurrencySelectionState)
    
    var id: String { "exchangeSheet" }
    
}

struct CurrencySelectionState {
    var currencies: [Currency]
    var selectedCurrency: Currency?
}


enum FieldType {
    case quote
    case base
}

extension FieldType {
    var oposite: FieldType {
        switch self {
        case .quote:
            return .base
        case .base:
            return .quote
        }
    }
}

