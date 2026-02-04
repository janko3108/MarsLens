//
//  APIError.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic


import Foundation

enum APIError: Error {
    case badStatusCode(Int)
    case decodingFailed
    case unknown
}

final class MarsPhotosService {
    private let baseURL = URL(string: "https://rovers.nebulum.one/api/v1")!
    private let session: URLSession
    private let dateFormatter: DateFormatter

    enum DateFilter {
        case earthDate(Date)
        case sol(Int)
    }

    init(session: URLSession = .shared) {
        self.session = session

        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        self.dateFormatter = Formatter.apiDate
    }

    func fetchPhotos(
        rover: Rover,
        filter: DateFilter
    ) async throws -> [RoverPhoto] {

        let roverPath = rover.apiPathComponent
        var components = URLComponents(
            url: baseURL.appendingPathComponent("rovers/\(roverPath)/photos"),
            resolvingAgainstBaseURL: false
        )!

        switch filter {
        case .earthDate(let date):
            components.queryItems = [
                URLQueryItem(name: "earth_date", value: dateFormatter.string(from: date))
            ]
        case .sol(let sol):
            components.queryItems = [
                URLQueryItem(name: "sol", value: "\(sol)")
            ]
        }

        let (data, response) = try await session.data(from: components.url!)

        guard let http = response as? HTTPURLResponse else {
            throw APIError.unknown
        }

        guard (200..<300).contains(http.statusCode) else {
            throw APIError.badStatusCode(http.statusCode)
        }

        let decoded = try JSONDecoder().decode(RoverPhotosResponse.self, from: data)

        return decoded.photos.map { RoverPhoto(dto: $0, dateFormatter: dateFormatter) }
    }
    
    func fetchDateRange(rover: Rover, start: Date, end: Date) async throws -> [RoverPhoto] {
        let days = start.datesUntil(end)
        var output: [RoverPhoto] = []

        return try await withThrowingTaskGroup(of: [RoverPhoto].self) { group in
            for day in days {
                group.addTask {
                    try await self.fetchPhotos(
                        rover: rover,
                        filter: .earthDate(day)
                    )
                }
            }

            for try await dailyResults in group {
                output.append(contentsOf: dailyResults)
            }

            return Array(Set(output))
        }
    }

}
