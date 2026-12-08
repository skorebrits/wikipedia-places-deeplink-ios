//
//  WikipediaURLMapper.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Foundation
import PlacesDomain

enum WikipediaURLMapper {

    private static let coordinateStyle = FloatingPointFormatStyle<Double>(locale: Locale(identifier: "en_US_POSIX"))
        .precision(.fractionLength(0...6))
        .grouping(.never)

    static func map(location: Location) -> URL? {
        var components = URLComponents()
        components.scheme = "wikipedia"
        components.host = "places"
        components.queryItems = [
            URLQueryItem(name: "lat", value: location.latitude.formatted(coordinateStyle)),
            URLQueryItem(name: "lon", value: location.longitude.formatted(coordinateStyle)),
        ]
        return components.url
    }
}
