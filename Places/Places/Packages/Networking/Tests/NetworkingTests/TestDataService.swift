//
//  TestDataService.swift
//  Networking
//
//  Created by Sander Korebrits on 07/12/2026.
//

import Testing
import Foundation

@testable import Networking

struct TestDataService {

    @Test("Requests the given URL")
    func requestsURL() async throws {
        let url = URL(string: "https://example.com/other.json")!
        let session = StubIsURLSession(response: (Data(), StubIsURLSession.httpResponse(statusCode: 200)))
        let sut = DataService(urlSession: session)

        _ = try await sut.fetchData(url: url)

        #expect(await session.receivedRequests.map(\.url) == [url])
    }

    @Test("Returns data when request succeeds")
    func returnsData() async throws {
        let expected = Data("{\"locations\":[]}".utf8)
        let sut = StubIsURLSession.serviceWith(data: expected, statusCode: 200)

        let data = try await sut.fetchData(url: StubIsURLSession.testURL)

        #expect(data == expected)
    }

    @Test("Throws server for a server error status code")
    func throwsServer() async {
        let sut = StubIsURLSession.serviceWith(data: Data(), statusCode: 500)

        await #expect(throws: NetworkingError.server) {
            _ = try await sut.fetchData(url: StubIsURLSession.testURL)
        }
    }

    @Test("Throws invalidHTTPResponse for an unsuccessful status code")
    func throwsInvalidHTTPResponse() async {
        let sut = StubIsURLSession.serviceWith(data: Data(), statusCode: 404)

        await #expect(throws: NetworkingError.invalidHTTPResponse) {
            _ = try await sut.fetchData(url: StubIsURLSession.testURL)
        }
    }

    @Test("Maps session errors to NetworkingError")
    func mapsSessionError() async {
        let sut = StubIsURLSession.serviceWith(error: URLError(.notConnectedToInternet))

        await #expect(throws: NetworkingError.noInternet) {
            _ = try await sut.fetchData(url: StubIsURLSession.testURL)
        }
    }

    @Test(
        "Throws CancellationError when task is cancelled",
        arguments: [CancellationError() as any Error, URLError(.cancelled)]
    )
    func throwsCancellationError(error: any Error) async {
        let sut = StubIsURLSession.serviceWith(error: error)

        await #expect(throws: CancellationError.self) {
            _ = try await sut.fetchData(url: StubIsURLSession.testURL)
        }
    }
}
