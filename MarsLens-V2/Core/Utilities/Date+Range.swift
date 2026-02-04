//
//  Date+Range.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic

import Foundation

extension Date {

   
    func daysBetween(_ other: Date) -> Int {
        let calendar = Calendar.current
        let start = calendar.startOfDay(for: self)
        let end = calendar.startOfDay(for: other)
        let diff = calendar.dateComponents([.day], from: start, to: end).day ?? 0
        return abs(diff)
    }

   
    func datesUntil(_ end: Date) -> [Date] {
        let calendar = Calendar.current
        var dates: [Date] = []

        var current = calendar.startOfDay(for: self)
        let final = calendar.startOfDay(for: end)

        while current <= final {
            dates.append(current)
            current = calendar.date(byAdding: .day, value: 1, to: current)!
        }

        return dates
    }
}
