//
//  LocationsMapper.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Foundation
import PlacesDomain

enum LocationsMapper {

    static func map(response: LocationsResponse, createDate: Date = Date()) -> [Location] {
        response.locations.map {
            Location(
                name: $0.name ?? "-",
                longitude: $0.long,
                latitude: $0.lat,
                createDate: createDate,
                userCreated: false
            )
        }
    }
}
