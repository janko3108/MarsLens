//
//  RoverPhotoDTO.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic

import Foundation



struct RoverPhotoDTO: Decodable {

    struct Camera: Decodable {
        let id: Int
        let name: String
        let rover_id: Int
        let full_name: String
    }

    struct RoverInfo: Decodable {
        let id: Int
        let name: String
        let landing_date: String
        let launch_date: String?
        let status: String?
    }

    let id: Int
    let sol: Int
    let camera: Camera
    let img_src: String
    let earth_date: String
    let rover: RoverInfo
}

struct RoverPhotosResponse: Decodable {
    let photos: [RoverPhotoDTO]
}


extension RoverPhoto {
    init(dto: RoverPhotoDTO, dateFormatter: DateFormatter) {

        self.id = dto.id
        self.sol = dto.sol

        // Camera
        self.cameraCode = dto.camera.name
        self.cameraFullName = dto.camera.full_name

        // Rover
        self.roverName = dto.rover.name
        self.roverLaunchDate = dto.rover.launch_date ?? "Unknown"
        self.roverLandingDate = dto.rover.landing_date
        self.roverStatus = dto.rover.status ?? "unknown"

        // Image + date
        self.imgSrc = URL(string: dto.img_src) ?? URL(string: "https://example.com")!
        self.earthDate = dateFormatter.date(from: dto.earth_date) ?? .distantPast
    }
}
