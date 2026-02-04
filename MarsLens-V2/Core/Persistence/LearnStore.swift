//
//  LearnStore.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic


import SwiftUI
import Foundation
import Combine

@MainActor
final class LearnStore: ObservableObject {

    @Published private(set) var cards: [EduCard] = []
    @Published var searchQuery: String = ""

    var filteredCards: [EduCard] {
        let q = searchQuery.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !q.isEmpty else { return cards }

        let lower = q.lowercased()
        return cards.filter { $0.title.lowercased().contains(lower) }
    }

    func load() {
        guard cards.isEmpty else { return }

        guard let url = Bundle.main.url(forResource: "edu_cards", withExtension: "json") else {
            print("Edu cards JSON missing")
            return
        }

        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            cards = try decoder.decode([EduCard].self, from: data)
            print("Loaded \(cards.count) edu cards")
        } catch {
            print("Failed to load edu cards:", error)
        }
    }
}
