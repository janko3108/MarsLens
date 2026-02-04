//
//  TimelineDetailView.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic

import SwiftUI
import NukeUI

struct TimelineDetailView: View {
    let item: TimelineItem

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                if let imageName = item.image,
                   let url = URL(string: imageName) {

                    LazyImage(url: url) { state in
                        if let img = state.image {
                            img
                                .resizable()
                                .scaledToFill()
                        } else if state.error != nil {
                            Color.gray.opacity(0.3)
                        } else {
                            ProgressView()
                        }
                    }
                    .frame(height: 260)
                    .clipShape(RoundedRectangle(cornerRadius: 18))
                }

                Text(item.title)
                    .font(.title.bold())
                    .foregroundColor(.white)

                Text(item.dateFormatted)
                    .font(.headline)
                    .foregroundColor(.white.opacity(0.7))

                Text(item.summary)
                    .foregroundColor(.white.opacity(0.85))
                    .multilineTextAlignment(.leading)
                    .padding(.horizontal)

                if let url = item.link {
                    Link("Learn more", destination: url)
                        .font(.headline)
                        .foregroundColor(.blue)
                        .padding(.top, 10)
                }

                Spacer()
            }
            .padding()
        }
        .background(Color.black.ignoresSafeArea())
        .navigationTitle(item.rover)
        .toolbarRole(.editor)
    }
}
