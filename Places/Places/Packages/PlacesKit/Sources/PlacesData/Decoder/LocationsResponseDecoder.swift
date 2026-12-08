//
//  LocationsResponseDecoder.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Foundation

struct LocationsResponseDecoder {

    private let jsonDecoder: JSONDecoder

    init(jsonDecoder: JSONDecoder = .init()) {
        self.jsonDecoder = jsonDecoder
    }

    func decode(jsonData: Data) throws -> LocationsResponse {
        try jsonDecoder.decode(LocationsResponse.self, from: jsonData)
    }
}
