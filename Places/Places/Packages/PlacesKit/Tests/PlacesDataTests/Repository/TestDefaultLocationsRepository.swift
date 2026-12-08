//
//  TestDefaultLocationsRepository.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Testing
import Foundation
import Networking
import PlacesDomain

@testable import PlacesData

struct TestDefaultLocationsRepository {

    @Test("Starts without locations")
    func startsEmpty() async {
        let sut = DefaultLocationsRepository(url: StubDataFetching.testURL)

        #expect(await sut.locations.isEmpty)
    }

    @Test("Requests the given URL")
    func requestsURL() async throws {
        let url = URL(string: "https://example.com/other.json")!
        let fetching = StubDataFetching(jsonData: TestJSON.locations)
        let sut = DefaultLocationsRepository(url: url, dataFetching: fetching)

        try await sut.load()

        #expect(await fetching.requestedURLs == [url])
    }

    @Test("Loads locations")
    func loadsLocations() async throws {
        let fetching = StubDataFetching(jsonData: TestJSON.locations)
        let sut = DefaultLocationsRepository(url: StubDataFetching.testURL, dataFetching: fetching)

        try await sut.load()

        #expect(await sut.locations.count == 2)
    }

    @Test("Throws offline when there is no internet")
    func throwsOffline() async {
        let fetching = StubDataFetching(error: NetworkingError.noInternet)
        let sut = DefaultLocationsRepository(url: StubDataFetching.testURL, dataFetching: fetching)

        await #expect(throws: PlacesError.offline) {
            try await sut.load()
        }
    }

    @Test("Throws server for invalid JSON")
    func throwsServerForInvalidJSON() async {
        let fetching = StubDataFetching(jsonData: TestJSON.invalid)
        let sut = DefaultLocationsRepository(url: StubDataFetching.testURL, dataFetching: fetching)

        await #expect(throws: PlacesError.server) {
            try await sut.load()
        }
    }

    @Test("Rethrows CancellationError when task is cancelled")
    func rethrowsCancellationError() async {
        let fetching = StubDataFetching(error: CancellationError())
        let sut = DefaultLocationsRepository(url: StubDataFetching.testURL, dataFetching: fetching)

        await #expect(throws: CancellationError.self) {
            try await sut.load()
        }
    }

    @Test("Keeps the locations when loading fails")
    func keepsLocationsWhenLoadFails() async {
        let fetching = StubDataFetching(error: NetworkingError.noInternet)
        let sut = DefaultLocationsRepository(url: StubDataFetching.testURL, dataFetching: fetching)
        let location = Location(name: "Home", longitude: 4.89, latitude: 52.37, createDate: Date(), userCreated: true)
        await sut.save(location: location)

        try? await sut.load()

        #expect(await sut.locations == [location])
    }

    @Test("Saves a location")
    func savesLocation() async {
        let fetching = StubDataFetching(jsonData: TestJSON.locations)
        let sut = DefaultLocationsRepository(url: StubDataFetching.testURL, dataFetching: fetching)
        let location = Location(name: "Home", longitude: 4.89, latitude: 52.37, createDate: Date(), userCreated: true)

        await sut.save(location: location)

        #expect(await sut.locations == [location])
    }

    @Test("Deletes a location")
    func deletesLocation() async {
        let sut = DefaultLocationsRepository(url: StubDataFetching.testURL)
        let home = Location(name: "Home", longitude: 4.89, latitude: 52.37, createDate: Date(), userCreated: true)
        let work = Location(name: "Work", longitude: 4.9, latitude: 52.3, createDate: Date(), userCreated: true)
        await sut.save(location: home)
        await sut.save(location: work)

        await sut.delete(id: home.id)

        #expect(await sut.locations == [work])
    }
}
