//
//  FavoritesPhotoCell.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic



import SwiftUI
import NukeUI

struct FavoritesPhotoCell: View {
    let photo: RoverPhoto

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {

            LazyImage(url: photo.imgSrc) { state in
                if let image = state.image {
                    image.resizable().scaledToFill()
                } else {
                    Color.gray.opacity(0.3)
                }
            }
            .frame(height: 180)
            .clipShape(RoundedRectangle(cornerRadius: 14))

            Text(photo.roverName)
                .font(.caption)
                .fontWeight(.semibold)

            Text(photo.earthDateFormatted)
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
    }
}
