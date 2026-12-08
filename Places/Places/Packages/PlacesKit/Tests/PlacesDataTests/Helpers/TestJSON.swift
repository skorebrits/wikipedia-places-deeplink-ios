//
//  TestJSON.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Foundation

enum TestJSON {

    /// Two locations: one with a name, one without.
    static let locations = Data("""
    {
        "locations": [
            { "name": "Amsterdam", "lat": 52.3547498, "long": 4.8339215 },
            { "lat": 40.4380638, "long": -3.7495758 }
        ]
    }
    """.utf8)

    static let missingLatitude = Data("""
    { "locations": [ { "name": "Amsterdam", "long": 4.8339215 } ] }
    """.utf8)

    static let invalid = Data("not json".utf8)
}
