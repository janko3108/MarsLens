//
//  EduCard.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic



import Foundation

struct EduCard: Identifiable, Codable {
    let id: String
    let title: String
    let body: String
    let media: URL?      
}
