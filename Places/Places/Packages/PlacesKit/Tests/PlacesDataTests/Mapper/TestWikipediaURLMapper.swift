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

    @Test("Maps a location to a Wikipedia places URL")
    func mapsURL() {
        let location = Location(
            name: "Amsterdam",
            longitude: 4.8339215,
            latitude: 52.3547498,
            createDate: Date(),
            userCreated: false
        )

        let url = WikipediaURLMapper.map(location: location)

        #expect(url?.absoluteString == "wikipedia://places?lat=52.3547498&lon=4.8339215")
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

        #expect(url?.absoluteString == "wikipedia://places?lat=40.4380638&lon=-3.7495758")
    }
}
