//
//  LocationsRepository.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

public protocol LocationsRepository: Sendable {
    var locations: [Location] { get async }

    func load() async throws
    func save(location: Location) async
    func delete(id: Location.ID) async
}
