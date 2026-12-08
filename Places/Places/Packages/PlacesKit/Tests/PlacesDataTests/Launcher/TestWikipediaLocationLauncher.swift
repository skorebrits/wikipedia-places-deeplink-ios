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
    func usesSystemByDefault() async {
        let sut = WikipediaLocationLauncher()

        #expect(await !sut.launch(location: location))
    }

    @Test("Opens the Wikipedia places URL")
    func opensURL() async {
        let urlOpener = StubURLOpener(canOpen: true)
        let sut = WikipediaLocationLauncher(urlOpener: urlOpener)

        let isLaunched = await sut.launch(location: location)

        #expect(isLaunched)
        #expect(urlOpener.openedURLs.map(\.absoluteString) == ["wikipedia://places?lat=52.37&lon=4.89"])
    }

    @Test("Doesn't open anything when Wikipedia isn't installed")
    func doesNotOpen() async {
        let urlOpener = StubURLOpener(canOpen: false)
        let sut = WikipediaLocationLauncher(urlOpener: urlOpener)

        let isLaunched = await sut.launch(location: location)

        #expect(!isLaunched)
        #expect(urlOpener.openedURLs.isEmpty)
    }
}
