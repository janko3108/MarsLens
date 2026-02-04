// RoverPhoto.swift
// MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic

import Foundation

struct RoverPhoto: Identifiable, Hashable {
    let id: Int
    let imgSrc: URL
    let earthDate: Date
    let sol: Int

    
    let cameraCode: String
    let cameraFullName: String

   
    let roverName: String
    let roverLaunchDate: String
    let roverLandingDate: String
    let roverStatus: String

    
    var earthDateFormatted: String {
        earthDate.formatted(date: .long, time: .omitted)
    }

    var cameraName: String {
        cameraCode
    }

    var imageURL: URL {
        imgSrc
    }
}
