//  Created by Janko Leskovac & Kristijan Nincevic

import Foundation
import Combine

@MainActor
final class QuizStore: ObservableObject {

    enum Difficulty: String, CaseIterable, Codable, Identifiable {
        case easy
        case intermediate
        case hard

        var id: String { rawValue }

        var displayName: String {
            switch self {
            case .easy: return "Easy"
            case .intermediate: return "Intermediate"
            case .hard: return "Hard"
            }
        }
    }

    @Published private(set) var currentQuestion: QuizQuestion?
    @Published private(set) var score: Int = 0
    @Published private(set) var questionIndex: Int = 0
    @Published private(set) var isGameOver: Bool = false

    private var quizQuestions: [QuizQuestion] = []
    private var activeQuestions: [QuizQuestion] = []

    let maxPerQuiz = 5

   

    init() {
        loadQuizData()
    }

   

    private func loadQuizData() {
        guard let url = Bundle.main.url(forResource: "quiz_data", withExtension: "json"),
              let data = try? Data(contentsOf: url) else {
            print("❌ Could not find quiz_data.json in bundle")
            quizQuestions = []
            return
        }

        do {
            let decoded = try JSONDecoder().decode([QuizQuestion].self, from: data)
            quizQuestions = decoded
            print("📚 Loaded \(decoded.count) quiz questions")
        } catch {
            print("❌ Failed to decode quiz_data.json:", error)
            quizQuestions = []
        }
    }

    

    private func questions(for difficulty: Difficulty) -> [QuizQuestion] {
        quizQuestions.filter { $0.difficulty == difficulty.rawValue }
    }

    func start(difficulty: Difficulty) {
        let all = questions(for: difficulty)
        activeQuestions = Array(all.shuffled().prefix(maxPerQuiz))

        score = 0
        questionIndex = 0
        isGameOver = false
        currentQuestion = nil

        loadNext()
    }

   

    func submit(_ selectedIndex: Int) {
        if selectedIndex == currentQuestion?.correctIndex {
            score += 1
        }
        
    }

    func loadNext() {
        guard questionIndex < activeQuestions.count else {
            isGameOver = true
            currentQuestion = nil
            return
        }

        currentQuestion = activeQuestions[questionIndex]
        questionIndex += 1
    }

    func reset() {
        score = 0
        questionIndex = 0
        isGameOver = false
        currentQuestion = nil
    }
}
