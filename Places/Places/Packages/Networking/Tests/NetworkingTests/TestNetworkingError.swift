//
//  TestNetworkingError.swift
//  Networking
//
//  Created by Sander Korebrits on 07/12/2026.
//

import Testing
import Foundation

@testable import Networking

struct TestNetworkingError {

    @Test(
        "Returns noInternet",
        arguments: [URLError.Code.notConnectedToInternet, .networkConnectionLost, .dataNotAllowed]
    )
    func noInternet(code: URLError.Code) {
        let error = URLError(code)
        let sut = NetworkingError(error: error)

        #expect(sut == .noInternet)
    }

    @Test("Returns timedOut")
    func timedOut() {
        let error = URLError(.timedOut)
        let sut = NetworkingError(error: error)

        #expect(sut == .timedOut)
    }

    @Test(
        "Returns server",
        arguments: [URLError.Code.cannotFindHost, .cannotConnectToHost]
    )
    func server(code: URLError.Code) {
        let error = URLError(code)
        let sut = NetworkingError(error: error)

        #expect(sut == .server)
    }

    @Test("Returns unknown")
    func unknown() {
        let error = NSError(domain: "test", code: 0)
        let sut = NetworkingError(error: error)

        #expect(sut == .unknown)
    }

    @Test("Returns unknown for unmapped URLError")
    func unknownURLError() {
        let error = URLError(.badURL)
        let sut = NetworkingError(error: error)

        #expect(sut == .unknown)
    }
}
