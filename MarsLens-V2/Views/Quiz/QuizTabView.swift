//
//  QuizTabView.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic

import SwiftUI

struct QuizTabView: View {
    @StateObject private var quizStore = QuizStore()

    var body: some View {
        NavigationStack {
            DifficultySelectView()
                .environmentObject(quizStore)
                .navigationTitle("Mars Quiz")
                .navigationBarTitleDisplayMode(.inline)
        }
    }
}
