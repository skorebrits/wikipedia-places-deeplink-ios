//
//  TestWikipediaLocationLauncher.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Testing
import Foundation
import PlacesDomain

@testable import PlacesData

@MainActor
struct TestWikipediaLocationLauncher {

    private let location = Location(
        name: "Amsterdam",
        longitude: 4.89,
        latitude: 52.37,
        createDate: Date(),
        userCreated: false
    )

    @Test("Uses the system to open URLs by default")
    func usesSystemByDefault() {
        let sut = WikipediaLocationLauncher()

        #expect(!sut.canLaunch(location: location))
    }

    @Test("Can launch when Wikipedia is installed", arguments: [true, false])
    func canLaunch(installed: Bool) {
        let sut = WikipediaLocationLauncher(urlOpener: StubURLOpener(canOpen: installed))

        #expect(sut.canLaunch(location: location) == installed)
    }

    @Test("Opens the Wikipedia places URL")
    func opensURL() async {
        let urlOpener = StubURLOpener(canOpen: true)
        let sut = WikipediaLocationLauncher(urlOpener: urlOpener)

        await sut.launch(location: location)

        #expect(urlOpener.openedURLs.map(\.absoluteString) == ["wikipedia://places?lat=52.37&lon=4.89"])
    }

    @Test("Doesn't open anything when Wikipedia isn't installed")
    func doesNotOpen() async {
        let urlOpener = StubURLOpener(canOpen: false)
        let sut = WikipediaLocationLauncher(urlOpener: urlOpener)

        await sut.launch(location: location)

        #expect(urlOpener.openedURLs.isEmpty)
    }
}
