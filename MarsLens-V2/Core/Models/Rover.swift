//
//  Rover.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic



import Foundation


enum Rover: String, CaseIterable, Identifiable, Codable {
    case perseverance
    case curiosity

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .perseverance: return "Perseverance"
        case .curiosity:    return "Curiosity"
        }
    }

   
    var apiPathComponent: String {
        switch self {
        case .perseverance: return "perseverance"
        case .curiosity:    return "curiosity"
        }
    }
}
