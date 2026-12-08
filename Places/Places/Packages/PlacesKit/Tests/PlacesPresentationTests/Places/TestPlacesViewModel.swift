//
//  TestPlacesViewModel.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Testing
import Foundation
import PlacesDomain

@testable import PlacesPresentation

struct TestPlacesViewModel {

    private let strings = PlacesStrings(locale: Locale(identifier: "en_US"))
    private let amsterdam = Location(
        name: "Amsterdam",
        longitude: 4.8339215,
        latitude: 52.3547498,
        createDate: Date(),
        userCreated: false
    )

    @Test("Starts loading")
    func startsLoading() {
        let sut = PlacesViewModel(repository: PreviewLocationsRepository(locations: []), strings: strings)

        #expect(sut.state == .loading)
        #expect(sut.loadingViewData.message == strings.placesLoading)
    }

    @Test("Lists locations after loading")
    func listsLocations() async {
        let sut = PlacesViewModel(repository: PreviewLocationsRepository(locations: [amsterdam]), strings: strings)

        await sut.load()

        #expect(sut.state == .listLocations)
        #expect(sut.rows.map(\.id) == [amsterdam.id])
    }

    @Test("Maps a location to a row")
    func mapsRow() async throws {
        let sut = PlacesViewModel(repository: PreviewLocationsRepository(locations: [amsterdam]), strings: strings)

        await sut.load()

        let row = try #require(sut.rows.first)
        #expect(row.name == "Amsterdam")
        #expect(row.coordinate == "Lat 52.3547 · Lon 4.8339")
        #expect(row.accessibilityLabel == "Amsterdam, latitude 52.3547, longitude 4.8339")
    }

    @Test("Formats coordinates for the locale")
    func formatsForLocale() async throws {
        let sut = PlacesViewModel(
            repository: PreviewLocationsRepository(locations: [amsterdam]),
            strings: PlacesStrings(locale: Locale(identifier: "nl_NL"))
        )

        await sut.load()

        let row = try #require(sut.rows.first)
        #expect(row.coordinate == "Breedte 52,3547 · Lengte 4,8339")
    }

    @Test("Shows offline")
    func showsOffline() async {
        let sut = PlacesViewModel(
            repository: PreviewLocationsRepository(error: PlacesError.offline),
            strings: strings
        )

        await sut.load()

        let viewData = ErrorView.ViewData(
            title: strings.errorTitleOffline,
            message: strings.errorMessageOffline,
            retry: strings.errorRetry
        )
        #expect(sut.state == .error(viewData))
    }

    @Test("Shows server")
    func showsServer() async {
        let sut = PlacesViewModel(
            repository: PreviewLocationsRepository(error: PlacesError.server),
            strings: strings
        )

        await sut.load()

        let viewData = ErrorView.ViewData(
            title: strings.errorTitleServer,
            message: strings.errorMessageServer,
            retry: strings.errorRetry
        )
        #expect(sut.state == .error(viewData))
    }

    @Test("Shows unknown", arguments: [PlacesError.unknown as any Error, NSError(domain: "test", code: 0)])
    func showsUnknown(error: any Error) async {
        let sut = PlacesViewModel(repository: PreviewLocationsRepository(error: error), strings: strings)

        await sut.load()

        let viewData = ErrorView.ViewData(
            title: strings.errorTitleUnknown,
            message: strings.errorMessageUnknown,
            retry: strings.errorRetry
        )
        #expect(sut.state == .error(viewData))
    }

    @Test("Shows cancelled")
    func showsCancelled() async {
        let sut = PlacesViewModel(
            repository: PreviewLocationsRepository(error: CancellationError()),
            strings: strings
        )

        await sut.load()

        let viewData = ErrorView.ViewData(
            title: strings.errorTitleCancelled,
            message: strings.errorMessageCancelled,
            retry: strings.errorRetry
        )
        #expect(sut.state == .error(viewData))
    }
}
