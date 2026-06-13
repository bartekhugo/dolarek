//
//  TickersEndpoint.swift
//  Dolar1
//
//  Created by Bartek Hugo on 11/6/26.
//

import Foundation

enum TickersEndpoint: RequestDescriptor{
    case supportedCurrencies
    case usdcTickers([CurrencyCodeDTO])
    
    
    var path: String {
        switch self {
        case .supportedCurrencies: return "/tickers-currencies"
        case .usdcTickers: return "/tickers"
        }
    }
        
    var queryItems: [URLQueryItem]? {
        switch self {
        case .usdcTickers(let currencies):
            return [URLQueryItem(name: "currencies", value: currencies.joined(separator: ","))]
        case .supportedCurrencies:
            return nil
        }
    }

    var method: HTTPMethod {
        switch self {
        case .supportedCurrencies, .usdcTickers:  return .GET
        }
    }
}
