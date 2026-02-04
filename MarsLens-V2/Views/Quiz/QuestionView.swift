//  Created by Janko Leskovac & Kristijan Nincevic

import SwiftUI

struct QuestionView: View {
    @EnvironmentObject var quizStore: QuizStore
    @Environment(\.dismiss) var dismiss

    let difficulty: QuizStore.Difficulty
    @State private var selectedOption: Int? = nil

    private let maxPerQuiz = 5

    var body: some View {
        ZStack {
            StarBackground()
                .ignoresSafeArea()

            VStack(spacing: 22) {
                if quizStore.isGameOver {
                    scoreScreen
                } else if let question = quizStore.currentQuestion {
                    questionUI(question)
                } else {
                    ProgressView("Loading…")
                        .foregroundColor(.white)
                        .onAppear { loadGame() }
                }

                Spacer()
            }
            .padding(.horizontal, 20)
        }
        .navigationTitle(difficulty.rawValue)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button("Back") { dismiss() }
            }
        }
    }

    private func loadGame() {
        quizStore.start(difficulty: difficulty)
        selectedOption = nil
    }

    @ViewBuilder
    private func questionUI(_ question: QuizQuestion) -> some View {
        VStack(spacing: 20) {
            Text("Question \(quizStore.questionIndex) of \(maxPerQuiz)")
                .font(.headline)
                .foregroundColor(.white.opacity(0.8))

            Text(question.question)
                .font(.title2.weight(.semibold))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .padding(.bottom, 6)

            ForEach(question.options.indices, id: \.self) { idx in
                Button {
                    selectedOption = idx
                    quizStore.submit(idx)
                } label: {
                    Text(question.options[idx])
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(optionColor(idx))
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                        .foregroundColor(.white)
                }
                .disabled(selectedOption != nil)
            }

            if selectedOption != nil {
                Button("Next") {
                    selectedOption = nil
                    quizStore.loadNext()
                }
                .buttonStyle(.borderedProminent)
                .padding(.top, 10)
            }
        }
    }

    private var scoreScreen: some View {
        VStack(spacing: 18) {
            Text("🎉 Finished!")
                .font(.largeTitle.bold())
                .foregroundColor(.white)

            Text("Score: \(quizStore.score)/\(maxPerQuiz)")
                .font(.title2)
                .foregroundColor(.white.opacity(0.9))

            Button("Play Again") {
                loadGame()
            }
            .buttonStyle(.borderedProminent)
            .padding(.top, 12)

            Button("Go Back") {
                dismiss()
            }
            .foregroundColor(.white.opacity(0.8))
            .padding(.top, 6)
        }
    }

    private func optionColor(_ idx: Int) -> Color {
        guard let selected = selectedOption,
              let correct = quizStore.currentQuestion?.correctIndex else {
            return Color.white.opacity(0.18)
        }
        if idx == correct { return .green.opacity(0.6) }
        if idx == selected { return .red.opacity(0.6) }
        return Color.white.opacity(0.18)
    }
}
