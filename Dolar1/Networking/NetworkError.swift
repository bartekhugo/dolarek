//
//  NetworkError.swift
//  Dolar1
//
//  Created by Bartek Hugo on 11/6/26.
//

import Foundation

enum NetworkError: Error {
    case badResponse
    case statusCode(Int, Data)
    case invalidURL(String)
    case decodingFailed(type: Any.Type, data: Data, underlying: Error)
    case requestFailed(endpoint: String, underlying: Error)
}
