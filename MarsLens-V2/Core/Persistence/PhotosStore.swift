//  Created by Janko Leskovac & Kristijan Nincevic

import SwiftUI
import Foundation
import Combine

@MainActor
final class PhotosStore: ObservableObject {

    enum SortOrder {
        case newestFirst
        case oldestFirst
    }

    enum DateMode {
        case earthDate
        case sol
        case earthRange
    }

    @Published var rangeStart: Date = Calendar.current.date(byAdding: .day, value: -3, to: Date())!
    @Published var rangeEnd: Date = Date()
    @Published var currentRover: Rover = .perseverance
    @Published var dateMode: DateMode = .earthDate
    @Published var selectedEarthDate: Date = Date()
    @Published var selectedSol: Int = 1000
    @Published var sortOrder: SortOrder = .newestFirst

    @Published private(set) var allPhotos: [RoverPhoto] = []
    @Published private(set) var visiblePhotos: [RoverPhoto] = []
    @Published private(set) var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var cachedPhotos: [RoverPhoto] = []

    private let pageSize = 24
    private let service = MarsPhotosService()

  
    func resetPhotos() {
        allPhotos = []
        visiblePhotos = []
        errorMessage = nil
       
    }


    func refresh() async {
        guard !isLoading else { return }
        isLoading = true
        errorMessage = nil

       
        if dateMode == .earthRange {
            isLoading = false
            return
        }

        do {
            let filter: MarsPhotosService.DateFilter =
                dateMode == .earthDate ?
                    .earthDate(selectedEarthDate) :
                    .sol(selectedSol)

            let photos = try await service.fetchPhotos(rover: currentRover, filter: filter)
            let sorted = sort(photos: photos)

            allPhotos = sorted
            visiblePhotos = Array(sorted.prefix(pageSize))
            updateCache(with: sorted)

        } catch {
            allPhotos = []
            visiblePhotos = []
            errorMessage = "Unable to load photos."
        }

        isLoading = false
    }

   
    func fetchRange() async {
        guard !isLoading else { return }
        isLoading = true
        errorMessage = nil

        do {
            let photos = try await service.fetchDateRange(
                rover: currentRover,
                start: rangeStart,
                end: rangeEnd
            )

            let sorted = sort(photos: photos)
            allPhotos = sorted
            visiblePhotos = Array(sorted.prefix(pageSize))
            updateCache(with: sorted)

        } catch {
            allPhotos = []
            visiblePhotos = []
            errorMessage = "Unable to load photos."
        }

        isLoading = false
    }

    
    func loadMoreIfNeeded(currentItem: RoverPhoto?) {
        guard let currentItem else { return }
        guard let index = visiblePhotos.firstIndex(of: currentItem) else { return }

        let thresholdIndex = visiblePhotos.index(visiblePhotos.endIndex, offsetBy: -6)

        if index >= thresholdIndex {
            loadMore()
        }
    }

    private func loadMore() {
        guard visiblePhotos.count < allPhotos.count else { return }
        let nextCount = min(visiblePhotos.count + pageSize, allPhotos.count)
        visiblePhotos.append(contentsOf: allPhotos[visiblePhotos.count..<nextCount])
    }

    
    func applySortOrder() {
        let sorted = sort(photos: allPhotos)
        allPhotos = sorted

        let count = min(visiblePhotos.count, sorted.count)
        visiblePhotos = Array(sorted.prefix(count))
    }

    private func sort(photos: [RoverPhoto]) -> [RoverPhoto] {
        switch sortOrder {
        case .newestFirst:
            return photos.sorted { $0.earthDate > $1.earthDate }
        case .oldestFirst:
            return photos.sorted { $0.earthDate < $1.earthDate }
        }
    }

    
    private func updateCache(with newPhotos: [RoverPhoto]) {
        guard !newPhotos.isEmpty else { return }

        var byId = Dictionary(uniqueKeysWithValues: cachedPhotos.map { ($0.id, $0) })
        for photo in newPhotos {
            byId[photo.id] = photo
        }

        cachedPhotos = Array(byId.values)
    }
}
