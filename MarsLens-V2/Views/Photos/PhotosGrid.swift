//
//  PhotosGrid.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic



import SwiftUI
import NukeUI

struct PhotosGrid: View {
    @EnvironmentObject var photosStore: PhotosStore

    var body: some View {

        let spacing: CGFloat = 12
        let totalHorizontalPadding: CGFloat = spacing * 3
        let columnWidth = (UIScreen.main.bounds.width - totalHorizontalPadding) / 2

        ScrollView {
            MasonryGrid(
                items: photosStore.visiblePhotos,
                numberOfColumns: 2,
                spacing: spacing
            ) { photo in
                NavigationLink {
                    PhotoDetailView(photo: photo)
                } label: {
                    PhotoCell(photo: photo, width: columnWidth)
                        .onAppear {
                            photosStore.loadMoreIfNeeded(currentItem: photo)
                        }
                }
            }
            .padding(.horizontal, spacing)
        }
    }
}
