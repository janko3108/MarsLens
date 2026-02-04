//  Created by Janko Leskovac & Kristijan Nincevic

import SwiftUI
import NukeUI

struct PhotoCell: View {
    let photo: RoverPhoto
    let width: CGFloat

    @EnvironmentObject var favorites: FavoritesStore

    private var isFavorite: Bool {
        favorites.isFavorite(photo)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {

            LazyImage(url: photo.imgSrc) { state in
                if let image = state.image {
                    image
                        .resizable()
                        .scaledToFill()
                } else if state.error != nil {
                    Color.gray.opacity(0.3)
                } else {
                    ProgressView()
                }
            }
            .frame(width: width, height: dynamicHeight(for: width))
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .clipped()
            .overlay(alignment: .topTrailing) {
                if isFavorite {
                    Image(systemName: "heart.fill")
                        .font(.title3)
                        .foregroundColor(.red)
                        .padding(6)
                        .background(.white.opacity(0.9))
                        .clipShape(Circle())
                        .padding(6)
                }
            }

            Text(photo.roverName)
                .font(.caption)
                .fontWeight(.semibold)

            Text(photo.earthDateFormatted)
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .frame(width: width)
    }

    private func dynamicHeight(for width: CGFloat) -> CGFloat {
        let base = width * 1.2
        let variation = [0.9, 1.1, 1.3].randomElement()!
        return base * variation
    }
}
