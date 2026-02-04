//
//  FavoritesStore.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic

import Foundation
import SwiftUI
import Combine

@MainActor
final class FavoritesStore: ObservableObject {

    @Published private(set) var favorites: Set<Int> = []

    private let key = "favorite_photo_ids"

    init() {
        load()
    }

 

    func isFavorite(_ photo: RoverPhoto) -> Bool {
        favorites.contains(photo.id)
    }

    func add(_ id: Int) {
        favorites.insert(id)
        save()
    }

    func remove(_ id: Int) {
        favorites.remove(id)
        save()
    }

    func toggle(_ photo: RoverPhoto) {
        if isFavorite(photo) {
            remove(photo.id)
        } else {
            add(photo.id)
        }
    }

  

    private func save() {
        let array = Array(favorites)
        UserDefaults.standard.set(array, forKey: key)
    }

    private func load() {
        if let saved = UserDefaults.standard.array(forKey: key) as? [Int] {
            favorites = Set(saved)
        }
    }
}
