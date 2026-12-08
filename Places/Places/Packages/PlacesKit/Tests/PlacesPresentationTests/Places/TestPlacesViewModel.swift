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
    private let home = Location(
        name: "Home",
        longitude: 4.89,
        latitude: 52.37,
        createDate: Date(),
        userCreated: true
    )

    @Test("Starts loading")
    func startsLoading() {
        let sut = PlacesViewModel(
            repository: PreviewLocationsRepository(locations: []),
            launcher: PreviewLocationLauncher(),
            strings: strings
        )

        #expect(sut.state == .loading)
        #expect(sut.loadingViewData.message == strings.placesLoading)
    }

    @Test("Lists locations after loading")
    func listsLocations() async {
        let sut = PlacesViewModel(
            repository: PreviewLocationsRepository(locations: [amsterdam]),
            launcher: PreviewLocationLauncher(),
            strings: strings
        )

        await sut.load()

        #expect(sut.state == .listLocations)
        #expect(sut.suggestedRows.map(\.id) == [amsterdam.id])
    }

    @Test("Shows a placeholder for a location without a name")
    func mapsUnnamedRow() async throws {
        let unnamed = Location(
            name: nil,
            longitude: -3.7495758,
            latitude: 40.4380638,
            createDate: Date(),
            userCreated: false
        )
        let sut = PlacesViewModel(
            repository: PreviewLocationsRepository(locations: [unnamed]),
            launcher: PreviewLocationLauncher(),
            strings: strings
        )

        await sut.load()

        let row = try #require(sut.suggestedRows.first)
        #expect(row.name == strings.placesNameUnnamed)
        #expect(row.accessibilityLabel.hasPrefix(strings.placesNameUnnamed))
    }

    @Test("Maps a location to a row")
    func mapsRow() async throws {
        let sut = PlacesViewModel(
            repository: PreviewLocationsRepository(locations: [amsterdam]),
            launcher: PreviewLocationLauncher(),
            strings: strings
        )

        await sut.load()

        let row = try #require(sut.suggestedRows.first)
        #expect(row.name == "Amsterdam")
        #expect(row.coordinate == "Lat 52.3547 · Lon 4.8339")
        #expect(row.accessibilityLabel == "Amsterdam, latitude 52.3547, longitude 4.8339")
        #expect(row.accessibilityHint == strings.placesRowHint)
    }

    @Test("Formats coordinates for the locale")
    func formatsForLocale() async throws {
        let sut = PlacesViewModel(
            repository: PreviewLocationsRepository(locations: [amsterdam]),
            launcher: PreviewLocationLauncher(),
            strings: PlacesStrings(locale: Locale(identifier: "nl_NL"))
        )

        await sut.load()

        let row = try #require(sut.suggestedRows.first)
        #expect(row.coordinate == "Breedte 52,3547 · Lengte 4,8339")
    }

    @Test("Disables adding a location while loading")
    func addDisabledWhileLoading() {
        let sut = PlacesViewModel(
            repository: PreviewLocationsRepository(locations: []),
            launcher: PreviewLocationLauncher(),
            strings: strings
        )

        #expect(!sut.isAddLocationButtonEnabled)
    }

    @Test("Disables adding a location after an error")
    func addDisabledOnError() async {
        let sut = PlacesViewModel(
            repository: PreviewLocationsRepository(error: PlacesError.offline),
            launcher: PreviewLocationLauncher(),
            strings: strings
        )

        await sut.load()

        #expect(!sut.isAddLocationButtonEnabled)
    }

    @Test("Enables adding a location when the list is shown")
    func addEnabledWithList() async {
        let sut = PlacesViewModel(
            repository: PreviewLocationsRepository(locations: [amsterdam]),
            launcher: PreviewLocationLauncher(),
            strings: strings
        )

        await sut.load()

        #expect(sut.isAddLocationButtonEnabled)
    }

    @Test("Saves and shows an added location")
    func addsLocation() async {
        let repository = PreviewLocationsRepository(error: PlacesError.offline)
        let sut = PlacesViewModel(repository: repository, launcher: PreviewLocationLauncher(), strings: strings)
        await sut.load()

        await sut.add(location: home)

        #expect(await repository.locations == [home])
        #expect(sut.state == .listLocations)
        #expect(sut.myPlaceRows.map(\.id) == [home.id])
    }

    @Test("Splits my places from the suggested places")
    func splitsSections() async {
        let sut = PlacesViewModel(
            repository: PreviewLocationsRepository(locations: [amsterdam]),
            launcher: PreviewLocationLauncher(),
            strings: strings
        )
        await sut.load()

        await sut.add(location: home)

        #expect(sut.myPlaceRows.map(\.id) == [home.id])
        #expect(sut.suggestedRows.map(\.id) == [amsterdam.id])
    }

    @Test("Deletes one of my places")
    func deletesMyPlace() async {
        let repository = PreviewLocationsRepository(locations: [amsterdam])
        let sut = PlacesViewModel(repository: repository, launcher: PreviewLocationLauncher(), strings: strings)
        await sut.load()
        await sut.add(location: home)

        await sut.deleteMyPlaces(at: IndexSet(integer: 0))

        #expect(await repository.locations == [amsterdam])
        #expect(sut.myPlaceRows.isEmpty)
        #expect(sut.suggestedRows.map(\.id) == [amsterdam.id])
    }

    @Test("Launches the location of a row")
    func launchesLocation() async {
        let launcher = PreviewLocationLauncher()
        let sut = PlacesViewModel(
            repository: PreviewLocationsRepository(locations: [amsterdam]),
            launcher: launcher,
            strings: strings
        )
        await sut.load()

        await sut.launch(id: amsterdam.id)

        #expect(launcher.launchedLocations == [amsterdam])
        #expect(!sut.isShowingWikipediaAlert)
    }

    @Test("Shows an alert when Wikipedia isn't installed")
    func showsWikipediaAlert() async {
        let launcher = PreviewLocationLauncher(canLaunch: false)
        let sut = PlacesViewModel(
            repository: PreviewLocationsRepository(locations: [amsterdam]),
            launcher: launcher,
            strings: strings
        )
        await sut.load()

        await sut.launch(id: amsterdam.id)

        #expect(sut.isShowingWikipediaAlert)
        #expect(launcher.launchedLocations.isEmpty)
    }

    @Test("Launches nothing for an unknown row")
    func launchesNothingForUnknownRow() async {
        let launcher = PreviewLocationLauncher()
        let sut = PlacesViewModel(
            repository: PreviewLocationsRepository(locations: [amsterdam]),
            launcher: launcher,
            strings: strings
        )
        await sut.load()

        await sut.launch(id: UUID())

        #expect(launcher.launchedLocations.isEmpty)
    }

    @Test("Shows offline")
    func showsOffline() async {
        let sut = PlacesViewModel(
            repository: PreviewLocationsRepository(error: PlacesError.offline),
            launcher: PreviewLocationLauncher(),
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
            launcher: PreviewLocationLauncher(),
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
        let sut = PlacesViewModel(
            repository: PreviewLocationsRepository(error: error),
            launcher: PreviewLocationLauncher(),
            strings: strings
        )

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
            launcher: PreviewLocationLauncher(),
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
