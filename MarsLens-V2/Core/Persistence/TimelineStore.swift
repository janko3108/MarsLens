//
//  TimelineStore.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic


import Foundation
import Combine
final class TimelineStore: ObservableObject {
    @Published var items: [TimelineItem] = []

    func load() {
        guard let url = Bundle.main.url(forResource: "timeline", withExtension: "json") else {
            print("timeline.json missing")
            return
        }

        do {
            let data = try Data(contentsOf: url)

            let decoder = JSONDecoder()

           
            let df = DateFormatter()
            df.locale = Locale(identifier: "en_US_POSIX")
            df.dateFormat = "yyyy-MM-dd"

            decoder.dateDecodingStrategy = .formatted(df)

            items = try decoder.decode([TimelineItem].self, from: data)

        } catch {
            print("Failed to load timeline: \(error)")
        }
    }

}
