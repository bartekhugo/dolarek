//
//  Config.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

import Foundation

enum AppConfig {
    
    private enum Keys {
        static let tickersAPIUrl = "TICKERS_API_URL"
        static let tickersAPIUrlScheme = "TICKERS_API_URL_SCHEME"
    }

    static var TickersApiUrl: URL {
        return URL(string: "\(string(Keys.tickersAPIUrlScheme))://\(string(Keys.tickersAPIUrl))")!
    }
}

extension AppConfig {
    private static func string(_ key: String) -> String {
        guard let value = Bundle.main.object(forInfoDictionaryKey: key) as? String else {
            fatalError("Missing config key: \(key)")
        }
        return value
    }
}
