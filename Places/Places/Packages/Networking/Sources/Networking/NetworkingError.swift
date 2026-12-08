//
//  NetworkingError.swift
//  Networking
//
//  Created by Sander Korebrits on 07/12/2026.
//

import Foundation

public enum NetworkingError: Error {
    case invalidHTTPResponse
    case noInternet
    case timedOut
    case server
    case unknown

    public init(error: any Error) {
        guard let error = error as? URLError else {
            self = .unknown
            return
        }

        switch error.code {
        case .notConnectedToInternet,
                .dataNotAllowed,
                .networkConnectionLost:
            self = .noInternet
        case .cannotFindHost,
                .cannotConnectToHost:
            self = .server
        case .timedOut:
            self = .timedOut
        default:
            self = .unknown
        }
    }
}
