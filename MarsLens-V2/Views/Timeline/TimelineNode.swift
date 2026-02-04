//
//  TimelineNode.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic

import SwiftUI
import NukeUI

struct TimelineNode: View {
    let item: TimelineItem

    var body: some View {
        VStack(spacing: 14) {

            if let imageURLString = item.image,
               let url = URL(string: imageURLString) {

                LazyImage(url: url) { state in
                    if let image = state.image {
                        image
                            .resizable()
                            .scaledToFill()
                    } else if state.error != nil {
                        Color.gray.opacity(0.25)
                            .overlay(
                                Image(systemName: "exclamationmark.triangle")
                                    .foregroundColor(.white.opacity(0.5))
                                    .font(.title)
                            )
                    } else {
                        ProgressView()
                    }
                }
                .frame(width: 220, height: 130)
                .clipShape(RoundedRectangle(cornerRadius: 18))

            } else {
                RoundedRectangle(cornerRadius: 18)
                    .fill(Color.gray.opacity(0.2))
                    .frame(width: 220, height: 130)
                    .overlay(
                        Image(systemName: "photo")
                            .font(.largeTitle)
                            .foregroundColor(.white.opacity(0.4))
                    )
            }

            Text(item.title)
                .font(.headline)
                .foregroundColor(.white)

            Text(item.dateFormatted)
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.6))

            Text(item.summary)
                .font(.footnote)
                .foregroundColor(.white.opacity(0.85))
                .multilineTextAlignment(.center)
                .frame(maxWidth: 230)

        }
        .padding(.vertical, 16)
        .padding(.horizontal, 14)
        .background(.ultraThinMaterial)                         
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.white.opacity(0.15), lineWidth: 1)
        )
    }
}

