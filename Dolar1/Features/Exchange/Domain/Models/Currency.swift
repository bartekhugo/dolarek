//
//  Currency.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

struct Currency: Equatable, Hashable, Identifiable {
    var id: String
    let code: String
}

extension Currency {
    init(code: String) {
        self.id = code
        self.code = code
    }
}
