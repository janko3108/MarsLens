//
//  LearnCardView.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic


import SwiftUI
import NukeUI

struct LearnCardView: View {
    let card: EduCard

    var body: some View {
        HStack(spacing: 14) {

           
            if let url = card.media {
                LazyImage(url: url) { state in
                    if let image = state.image {
                        image
                            .resizable()
                            .scaledToFill()
                    } else if state.error != nil {
                        Color.gray.opacity(0.25)
                            .overlay(Image(systemName: "antenna.radiowaves.left.and.right")
                                .foregroundColor(.white.opacity(0.6)))
                    } else {
                        ProgressView()
                    }
                }
                .frame(width: 80, height: 80)
                .clipShape(RoundedRectangle(cornerRadius: 14))
            } else {
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color.white.opacity(0.06))
                    .frame(width: 80, height: 80)
                    .overlay(
                        Image(systemName: "sparkles")
                            .foregroundColor(.white.opacity(0.5))
                    )
            }

            VStack(alignment: .leading, spacing: 6) {
                Text(card.title)
                    .font(.headline)
                    .foregroundColor(.white)

                Text(card.body)
                    .font(.footnote)
                    .foregroundColor(.white.opacity(0.8))
                    .lineLimit(3)
            }

            Spacer()
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(Color.white.opacity(0.08))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(Color.white.opacity(0.16), lineWidth: 1)
                )
        )
    }
}
