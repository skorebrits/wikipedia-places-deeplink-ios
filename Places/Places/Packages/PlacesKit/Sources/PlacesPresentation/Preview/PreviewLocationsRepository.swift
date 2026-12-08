//
//  PreviewLocationsRepository.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Foundation
import PlacesDomain

actor PreviewLocationsRepository: LocationsRepository {

    private let result: Result<[Location], any Error>
    private(set) var locations: [Location] = []

    init(locations: [Location]) {
        result = .success(locations)
    }

    init(error: any Error) {
        result = .failure(error)
    }

    func load() async throws {
        locations = try result.get()
    }

    func save(location: Location) {
        locations.append(location)
    }

    func delete(id: Location.ID) {
        locations.removeAll { $0.id == id }
    }
}

extension [Location] {
    static let preview = [
        location(name: "Amsterdam", latitude: 52.3547498, longitude: 4.8339215),
        location(name: "Mumbai", latitude: 19.0759837, longitude: 72.8776559),
        location(name: "Copenhagen", latitude: 55.6760968, longitude: 12.5683372),
    ]

    private static func location(name: String, latitude: Double, longitude: Double) -> Location {
        Location(name: name, longitude: longitude, latitude: latitude, createDate: Date(), userCreated: false)
    }
}
