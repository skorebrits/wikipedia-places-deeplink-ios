//
//  TestLocationsResponseDecoder.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Testing
import Foundation

@testable import PlacesData

struct TestLocationsResponseDecoder {

    @Test("Decodes locations")
    func decodesLocations() throws {
        let sut = LocationsResponseDecoder()

        let response = try sut.decode(jsonData: TestJSON.locations)

        #expect(response.locations.count == 2)
        #expect(response.locations.first?.name == "Amsterdam")
        #expect(response.locations.first?.lat == 52.3547498)
        #expect(response.locations.first?.long == 4.8339215)
    }

    @Test("Decodes a location without a name")
    func decodesMissingName() throws {
        let sut = LocationsResponseDecoder()

        let response = try sut.decode(jsonData: TestJSON.locations)

        #expect(response.locations.last?.name == nil)
    }

    @Test("Throws DecodingError for invalid JSON", arguments: [TestJSON.invalid, TestJSON.missingLatitude])
    func throwsDecodingError(jsonData: Data) {
        let sut = LocationsResponseDecoder()

        #expect(throws: DecodingError.self) {
            try sut.decode(jsonData: jsonData)
        }
    }
}
