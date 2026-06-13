//
//  Ticker.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

// MARK: - Models

import Foundation

struct Ticker: Sendable {
    let pair: CurrencyPair
    let ask: Decimal
    let bid: Decimal
    let date: Date
}

extension CurrencyPair {
    init?(book: String) {
        let parts = book.split(separator: "_")
        guard parts.count == 2 else { return nil }

        self.base = Currency(code:String(parts[0]).uppercased())
        self.quote = Currency(code:String(parts[1]).uppercased())
    }
}

