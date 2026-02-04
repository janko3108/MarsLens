//
//  DifficultySelectView.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic

import SwiftUI

struct DifficultySelectView: View {
    @EnvironmentObject var quizStore: QuizStore
    @State private var selectedDifficulty: QuizStore.Difficulty?

    var body: some View {
        ZStack {
            StarBackground()
                .ignoresSafeArea()

            VStack(spacing: 28) {
                Text("🧠 Mars Quiz")
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)
                    .padding(.top, 40)

                Text("Choose your challenge:")
                    .font(.title2.weight(.medium))
                    .foregroundColor(.white.opacity(0.9))

                VStack(spacing: 18) {
                    ForEach(QuizStore.Difficulty.allCases) { difficulty in
                        Button {
                            selectedDifficulty = difficulty
                        } label: {
                            Text(difficulty.rawValue)
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue.opacity(0.45))
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                                .foregroundColor(.white)
                        }
                    }
                }
                .padding(.horizontal, 32)

                Spacer()
            }
        }
        .sheet(item: $selectedDifficulty) { difficulty in
            QuestionView(difficulty: difficulty)
                .environmentObject(quizStore)
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}
