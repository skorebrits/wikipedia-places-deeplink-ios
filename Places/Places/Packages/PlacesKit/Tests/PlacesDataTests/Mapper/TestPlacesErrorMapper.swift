//
//  TestPlacesErrorMapper.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Testing
import Foundation
import Networking
import PlacesDomain

@testable import PlacesData

struct TestPlacesErrorMapper {

    @Test("Returns offline")
    func offline() {
        let sut = PlacesErrorMapper.map(error: NetworkingError.noInternet)

        #expect(sut == .offline)
    }

    @Test(
        "Returns server",
        arguments: [NetworkingError.timedOut, .invalidHTTPResponse, .server]
    )
    func server(error: NetworkingError) {
        let sut = PlacesErrorMapper.map(error: error)

        #expect(sut == .server)
    }

    @Test("Returns server for DecodingError")
    func serverForDecodingError() {
        let error = DecodingError.dataCorrupted(.init(codingPath: [], debugDescription: "test"))
        let sut = PlacesErrorMapper.map(error: error)

        #expect(sut == .server)
    }

    @Test(
        "Returns unknown for unmapped errors",
        arguments: [NetworkingError.unknown as any Error, NSError(domain: "test", code: 0)]
    )
    func unknown(error: any Error) {
        let sut = PlacesErrorMapper.map(error: error)

        #expect(sut == .unknown)
    }
}
