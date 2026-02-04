//
//  TimelineItem.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic

import Foundation

struct TimelineItem: Identifiable, Codable {
    let id: String
    let rover: String
    let title: String
    let summary: String
    let date: Date
    let image: String?
    let link: URL?

    var dateFormatted: String {
        let df = DateFormatter()
        df.dateStyle = .medium
        return df.string(from: date)
    }
    
    var solLabel: Int {
        Calendar.current.ordinality(of: .day, in: .year, for: date) ?? 0
    }

}
