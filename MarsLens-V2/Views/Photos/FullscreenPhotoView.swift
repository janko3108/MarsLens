//
//  FullscreenPhotoView.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic


import SwiftUI

struct FullscreenPhotoView: View {
    let photo: RoverPhoto
    @Binding var isFullscreen: Bool
    @State private var scale: CGFloat = 1.0

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            AsyncImage(url: photo.imageURL) { phase in
                switch phase {
                case .empty:
                    ProgressView()

                case .success(let img):
                    img
                        .resizable()
                        .scaledToFit()
                        .scaleEffect(scale)
                        .gesture(
                            MagnificationGesture()
                                .onChanged { value in scale = value }
                                .onEnded { _ in
                                    withAnimation { scale = 1.0 }
                                }
                        )

                case .failure(_):
                    Text("Failed to load")
                        .foregroundColor(.white)

                @unknown default:
                    EmptyView()
                }
            }

            VStack {
                HStack {
                    Spacer()
                    Button {
                        withAnimation { isFullscreen = false }
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 34))
                            .foregroundColor(.white.opacity(0.8))
                    }
                }
                .padding()
                Spacer()
            }
        }
    }
}
