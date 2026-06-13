//
//  ExchangeAction.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

import Foundation

enum ExchangeAction {
    case onAppear
    case selectCurrencySelected
    case currencySheetDismissed
    case currenciesLoaded([Currency])
    case tickersLoaded([Ticker])
    case currencySelected(Currency)
    case baseAmountChanged(Decimal)
    case quoteAmountChanged(Decimal)
    case directionToggled
    case failed(String)
    case recalculated(ExchangeResult)
}
