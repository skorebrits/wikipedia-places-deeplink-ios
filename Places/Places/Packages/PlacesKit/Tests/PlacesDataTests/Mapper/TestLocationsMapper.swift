//
//  TestLocationsMapper.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Testing
import Foundation

@testable import PlacesData

struct TestLocationsMapper {

    @Test("Maps an API model to a Location")
    func mapsLocation() throws {
        let response = LocationsResponse(locations: [LocationAPIModel(name: "Amsterdam", lat: 52.37, long: 4.89)])
        let createDate = Date(timeIntervalSince1970: 0)

        let location = try #require(LocationsMapper.map(response: response, createDate: createDate).first)

        #expect(location.name == "Amsterdam")
        #expect(location.latitude == 52.37)
        #expect(location.longitude == 4.89)
        #expect(location.createDate == createDate)
        #expect(!location.userCreated)
    }

    @Test("Uses a dash when the name is missing")
    func mapsMissingName() throws {
        let response = LocationsResponse(locations: [LocationAPIModel(name: nil, lat: 52.37, long: 4.89)])

        let location = try #require(LocationsMapper.map(response: response).first)

        #expect(location.name == "-")
    }

    @Test("Keeps the order of the response")
    func keepsOrder() {
        let response = LocationsResponse(locations: [
            LocationAPIModel(name: "Amsterdam", lat: 52.37, long: 4.89),
            LocationAPIModel(name: "Madrid", lat: 40.44, long: -3.75),
        ])

        let locations = LocationsMapper.map(response: response)

        #expect(locations.map(\.name) == ["Amsterdam", "Madrid"])
    }
}
