//
//  DetectDefaultCurrencyUseCase.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

import Foundation

protocol DetectLocalCurrencyUseCase {
    func execute() -> Currency?
}

struct DefaultDetectLocalCurrencyUseCase: DetectLocalCurrencyUseCase {
    func execute() -> Currency? {
        guard let code = Locale.current.currency?.identifier else {
            return nil
        }
        return Currency(code: code)
    }
}
