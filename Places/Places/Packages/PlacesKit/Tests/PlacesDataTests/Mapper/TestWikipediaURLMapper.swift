//
//  TestWikipediaURLMapper.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Testing
import Foundation
import PlacesDomain

@testable import PlacesData

struct TestWikipediaURLMapper {

    @Test("Maps a location to a Wikipedia places URL rounded to 6 decimals")
    func mapsURL() {
        let location = Location(
            name: "Amsterdam",
            longitude: 4.8339215,
            latitude: 52.3547498,
            createDate: Date(),
            userCreated: false
        )

        let url = WikipediaURLMapper.map(location: location)

        #expect(url?.absoluteString == "wikipedia://places?lat=52.35475&lon=4.833922")
    }

    @Test("Keeps negative coordinates")
    func mapsNegativeCoordinates() {
        let location = Location(
            name: "Madrid",
            longitude: -3.7495758,
            latitude: 40.4380638,
            createDate: Date(),
            userCreated: false
        )

        let url = WikipediaURLMapper.map(location: location)

        #expect(url?.absoluteString == "wikipedia://places?lat=40.438064&lon=-3.749576")
    }

    @Test("Writes small coordinates without scientific notation")
    func mapsSmallCoordinates() {
        let location = Location(
            name: "Null Island",
            longitude: -0.0001,
            latitude: 0.00001,
            createDate: Date(),
            userCreated: true
        )

        let url = WikipediaURLMapper.map(location: location)

        #expect(url?.absoluteString == "wikipedia://places?lat=0.00001&lon=-0.0001")
    }

    @Test("Writes whole coordinates without decimals")
    func mapsWholeCoordinates() {
        let location = Location(name: "Edge", longitude: -180, latitude: 90, createDate: Date(), userCreated: true)

        let url = WikipediaURLMapper.map(location: location)

        #expect(url?.absoluteString == "wikipedia://places?lat=90&lon=-180")
    }
}
