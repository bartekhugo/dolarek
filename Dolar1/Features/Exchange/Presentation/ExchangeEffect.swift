//
//  ExchangeEffect.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

enum ExchangeEffect {
    case showCurrencySelector
    case loadCurrencies
    case detectLocaleCurrency
    case loadTickers([Currency])
    case recalculate
}
