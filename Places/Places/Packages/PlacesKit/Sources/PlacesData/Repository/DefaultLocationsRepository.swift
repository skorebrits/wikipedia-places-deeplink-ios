//
//  DefaultLocationsRepository.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Foundation
import Networking
import PlacesDomain

public actor DefaultLocationsRepository: LocationsRepository {

    public private(set) var locations: [Location] = []

    private let service: any DataFetching
    private let locationsResponseDecoder = LocationsResponseDecoder()
    private let url: URL

    public init(url: URL, service: DataService = DataService()) {
        self.init(url: url, dataFetching: service)
    }

    init(url: URL, dataFetching service: any DataFetching) {
        self.url = url
        self.service = service
    }

    public func load() async throws {
        do {
            let jsonData = try await service.fetchData(url: url)
            let locationsResponse = try locationsResponseDecoder.decode(jsonData: jsonData)
            locations = LocationsMapper.map(response: locationsResponse)
        } catch let error as CancellationError {
            throw error
        } catch {
            throw PlacesErrorMapper.map(error: error)
        }
    }

    public func save(location: Location) {
        locations.append(location)
    }

    public func delete(id: Location.ID) {
        locations.removeAll { $0.id == id }
    }
}
