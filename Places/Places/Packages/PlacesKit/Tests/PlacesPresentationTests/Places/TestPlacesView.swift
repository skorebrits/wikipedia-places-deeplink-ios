//
//  TestPlacesView.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Testing
import Foundation
import PlacesDomain
import ViewInspector

@testable import PlacesPresentation

struct TestPlacesView {

    private let strings = PlacesStrings(locale: Locale(identifier: "en_US"))

    @Test("Shows loading before the locations are loaded")
    func showsLoading() throws {
        let sut = PlacesView(
            repository: PreviewLocationsRepository(locations: .preview),
            launcher: PreviewLocationLauncher(),
            strings: strings
        )

        #expect(throws: Never.self) { try sut.inspect().find(LoadingView.self) }
    }

    @Test("Shows a row per location after loading")
    func showsRows() async throws {
        let sut = PlacesView(
            repository: PreviewLocationsRepository(locations: .preview),
            launcher: PreviewLocationLauncher(),
            strings: strings
        )

        try await sut.inspect().navigationStack().callTask()

        #expect(try sut.inspect().findAll(LocationRowView.self).count == 3)
    }

    @Test("Shows only the suggested section without my places")
    func showsSuggestedSection() async throws {
        let sut = PlacesView(
            repository: PreviewLocationsRepository(locations: .preview),
            launcher: PreviewLocationLauncher(),
            strings: strings
        )

        try await sut.inspect().navigationStack().callTask()

        #expect(throws: Never.self) { try sut.inspect().find(text: strings.placesSectionSuggested) }
        #expect(throws: (any Error).self) { try sut.inspect().find(text: strings.placesSectionMine) }
    }

    @Test("Shows my places in their own section")
    func showsMyPlacesSection() async throws {
        let home = Location(name: "Home", longitude: 4.89, latitude: 52.37, createDate: Date(), userCreated: true)
        let sut = PlacesView(
            repository: PreviewLocationsRepository(locations: .preview + [home]),
            launcher: PreviewLocationLauncher(),
            strings: strings
        )

        try await sut.inspect().navigationStack().callTask()

        #expect(throws: Never.self) { try sut.inspect().find(text: strings.placesSectionMine) }
        #expect(try sut.inspect().findAll(LocationRowView.self).count == 4)
    }

    @Test("Shows the error after a failed load")
    func showsError() async throws {
        let sut = PlacesView(
            repository: PreviewLocationsRepository(error: PlacesError.offline),
            launcher: PreviewLocationLauncher(),
            strings: strings
        )

        try await sut.inspect().navigationStack().callTask()

        #expect(throws: Never.self) { try sut.inspect().find(text: strings.errorTitleOffline) }
    }
}
