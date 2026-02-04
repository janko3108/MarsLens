//
//  Formatter.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic



import Foundation

enum Formatter {
    static let apiDate: DateFormatter = {
        let f = DateFormatter()
        f.locale = Locale(identifier: "en_US_POSIX")
        f.dateFormat = "yyyy-MM-dd"
        return f
    }()
}
