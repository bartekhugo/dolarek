//
//  DateFormatter+Extensions.swift
//  Dolar1
//
//  Created by Bartek Hugo on 11/6/26.
//

import Foundation

extension DateFormatter {
    static let iso8601WithNanoseconds: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone(secondsFromGMT: 0)

        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSSSSSSS"

        return formatter
    }()
}
