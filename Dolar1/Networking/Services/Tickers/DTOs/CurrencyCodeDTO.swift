//
//  File.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

typealias CurrencyCodeDTO = String

extension Currency {
    var dto: CurrencyCodeDTO {
        code
    }
}
