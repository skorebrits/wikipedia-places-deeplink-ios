//
//  StubIsURLSession.swift
//  Networking
//
//  Created by Sander Korebrits on 07/12/2026.
//

import Foundation
import Networking

actor StubIsURLSession: IsURLSession {

    static let testURL = URL(string: "https://example.com/locations.json")!

    private let result: Result<(Data, URLResponse), any Error>
    private(set) var receivedRequests: [URLRequest] = []

    init(response: (Data, URLResponse)) {
        result = .success(response)
    }

    init(error: any Error) {
        result = .failure(error)
    }

    func data(for request: URLRequest, delegate: (any URLSessionTaskDelegate)?) async throws -> (Data, URLResponse) {
        receivedRequests.append(request)
        return try result.get()
    }

    static func httpResponse(statusCode: Int) -> HTTPURLResponse {
        HTTPURLResponse(url: testURL, statusCode: statusCode, httpVersion: nil, headerFields: nil)!
    }

    static func serviceWith(data: Data, statusCode: Int) -> DataService {
        DataService(urlSession: StubIsURLSession(response: (data, httpResponse(statusCode: statusCode))))
    }

    static func serviceWith(error: any Error) -> DataService {
        DataService(urlSession: StubIsURLSession(error: error))
    }
}
