//
//  Dependencies.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

import Foundation

protocol TickerRepositoryProviding {
    var tickerRepository: TickersRepository { get }
}

final class DIContainer: TickerRepositoryProviding  {
    
    var tickerRepository: TickersRepository = DefaultTickersRepository(
        remote: DefaultTickersService(baseURL: AppConfig.TickersApiUrl),
        local: FileTickersDataSource(),
        seed: BundleTickersSeedDataSource())
    
}
