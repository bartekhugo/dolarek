//
//  HTTPClient.swift
//  Dolar1
//
//  Created by Bartek Hugo on 11/6/26.
//

import Foundation

protocol HTTPClient {
    func execute(_ request: URLRequest) async throws -> (Data, HTTPURLResponse)
}
