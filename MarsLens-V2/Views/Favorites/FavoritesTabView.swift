//
//  FavoritesTabView.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic

import SwiftUI
import NukeUI

struct FavoritesTabView: View {
    @EnvironmentObject var photosStore: PhotosStore
    @EnvironmentObject var favoritesStore: FavoritesStore

    private var favoritePhotos: [RoverPhoto] {
        let ids = favoritesStore.favorites
        let matches = photosStore.cachedPhotos.filter { ids.contains($0.id) }
        return matches.sorted { $0.earthDate > $1.earthDate }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                
                StarBackground()
                    .ignoresSafeArea()

                Group {
                    if favoritePhotos.isEmpty {
                        emptyState
                    } else {
                        List {
                            ForEach(favoritePhotos, id: \.id) { photo in
                                NavigationLink {
                                    PhotoDetailView(photo: photo)
                                } label: {
                                    favoriteRow(photo)
                                }
                                .swipeActions(edge: .trailing) {
                                    Button(role: .destructive) {
                                        favoritesStore.remove(photo.id)
                                    } label: {
                                        Label("Remove", systemImage: "trash")
                                    }
                                }
                            }
                        }
                        .scrollContentBackground(.hidden)
                        .listStyle(.plain)
                    }
                }
            }
            .navigationTitle("Favorites")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    
    private func favoriteRow(_ photo: RoverPhoto) -> some View {
        HStack(spacing: 12) {

            LazyImage(url: photo.imgSrc) { state in
                if let image = state.image {
                    image.resizable().scaledToFill()
                } else if state.error != nil {
                    Color.gray.opacity(0.3)
                } else {
                    ProgressView()
                }
            }
            .frame(width: 90, height: 90)
            .clipShape(RoundedRectangle(cornerRadius: 14))

            VStack(alignment: .leading, spacing: 4) {
                Text(photo.roverName)
                    .font(.headline)
                    .foregroundColor(.white)

                Text(photo.cameraFullName)
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.85))
                    .lineLimit(1)

                HStack(spacing: 8) {
                    Text(photo.earthDateFormatted)
                    Text("Sol \(photo.sol)")
                }
                .font(.caption)
                .foregroundColor(.white.opacity(0.7))
            }

            Spacer()

            Image(systemName: "heart.fill")
                .foregroundColor(.red)
        }
        .padding(.vertical, 6)
        .listRowBackground(Color.clear)
    }

    
    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "heart.slash")
                .font(.system(size: 44))
                .foregroundColor(.white.opacity(0.7))

            Text("No favorites yet")
                .font(.headline)
                .foregroundColor(.white)

            Text("Open a photo and swipe right in the detail view to add it to favorites.")
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.65))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
