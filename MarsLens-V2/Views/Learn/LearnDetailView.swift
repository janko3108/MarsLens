//
//  LearnDetailView.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic


import SwiftUI
import NukeUI

struct LearnDetailView: View {
    let card: EduCard

    @State private var imageOffset: CGFloat = 0
    @State private var glowPulse: Bool = false

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {

              
                ZStack {
                    
                    Circle()
                        .fill(
                            RadialGradient(
                                colors: [
                                    Color.blue.opacity(0.25),
                                    Color.purple.opacity(0.10),
                                    Color.clear
                                ],
                                center: .center,
                                startRadius: glowPulse ? 40 : 80,
                                endRadius: 260
                            )
                        )
                        .blur(radius: 60)
                        .scaleEffect(glowPulse ? 1.1 : 0.9)
                        .animation(.easeInOut(duration: 3).repeatForever(autoreverses: true),
                                   value: glowPulse)

                    if let url = card.media {
                        LazyImage(url: url) { state in
                            if let img = state.image {
                                img
                                    .resizable()
                                    .scaledToFit()
                                    .offset(y: imageOffset * 0.15)
                                    .transition(.opacity.combined(with: .scale))
                            } else if state.error != nil {
                                Color.gray.opacity(0.25)
                            } else {
                                ProgressView()
                            }
                        }
                    }
                }
                .frame(maxHeight: 260)
                .clipShape(RoundedRectangle(cornerRadius: 22))
                .shadow(color: Color.white.opacity(0.15), radius: 16, y: 8)
                .padding(.top, 8)

             
                Text(card.title)
                    .font(.title.bold())
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 4)

                
                Text(card.body)
                    .font(.body)
                    .foregroundColor(.white.opacity(0.92))
                    .multilineTextAlignment(.leading)
                    .padding(.horizontal, 4)

                Spacer(minLength: 30)
            }
            .padding(.horizontal)
            .padding(.top, 10)
            .background(
                GeometryReader { geo in
                    Color.clear
                        .onChange(of: geo.frame(in: .global).minY) { newY in
                            imageOffset = -newY 
                        }
                }
            )
        }
        .background(Theme.spaceBlack.ignoresSafeArea())
        .onAppear {
            glowPulse = true
        }
        .navigationTitle("Learn")
        .navigationBarTitleDisplayMode(.inline)
    }
}
