//
//  PlacesErrorMapper.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Networking
import PlacesDomain

enum PlacesErrorMapper {

    static func map(error: any Error) -> PlacesError {
        switch error {
        case NetworkingError.noInternet:
            .offline
        case NetworkingError.timedOut,
            NetworkingError.invalidHTTPResponse,
            NetworkingError.server:
            .server
        case is DecodingError:
            .server
        default:
            .unknown
        }
    }
}
