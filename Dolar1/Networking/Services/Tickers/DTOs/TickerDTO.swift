//
//  Ticker.swift
//  Dolar1
//
//  Created by Bartek Hugo on 11/6/26.
//

import Foundation

struct TickerDTO: Codable {
    let ask: String
    let bid: String
    let book: String
    let date: String
}

extension Ticker {
    init(dto: TickerDTO) throws {
        guard
            let pair = CurrencyPair(book: dto.book),
            let ask = Decimal(string: dto.ask),
            let bid = Decimal(string: dto.bid),
            let date = DateFormatter.iso8601WithNanoseconds.date(from: dto.date)
        else {
            throw MappingError.invalidDTO
        }

        self.pair = pair
        self.ask = ask
        self.bid = bid
        self.date = date
    }
}
