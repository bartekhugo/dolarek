//
//  ExchangeDirection.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

enum ExchangeDirection {
    case baseToQuote
    case quoteToBase
}

extension ExchangeDirection {
    var toggled: ExchangeDirection {
        switch self {
        case .baseToQuote:
            return .quoteToBase
        case .quoteToBase:
            return .baseToQuote
        }
    }
}
