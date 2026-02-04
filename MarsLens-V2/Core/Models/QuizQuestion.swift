//
//  QuizQuestion.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic
 
import Foundation

struct QuizQuestion: Identifiable, Codable, Hashable {
    let id: UUID = UUID()
    let difficulty: String          
    let question: String
    let options: [String]
    let correctIndex: Int

    enum CodingKeys: String, CodingKey {
        case difficulty
        case question
        case options
        case correctIndex
    }
}
