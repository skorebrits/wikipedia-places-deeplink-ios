//
//  TestURLResponseValidate.swift
//  Networking
//
//  Created by Sander Korebrits on 07/12/2026.
//

import Testing
import Foundation

@testable import Networking

struct TestURLResponseValidate {

    private static let testURL = URL(string: "https://example.com/locations.json")!

    private static func httpResponse(statusCode: Int) -> HTTPURLResponse {
        HTTPURLResponse(url: testURL, statusCode: statusCode, httpVersion: nil, headerFields: nil)!
    }

    @Test("Is success for 2xx status code", arguments: [200, 299])
    func successFor2xx(statusCode: Int) {
        let sut = Self.httpResponse(statusCode: statusCode)

        #expect(sut.isSuccessHTTPResponse)
    }

    @Test("Is not success for non-2xx status code", arguments: [199, 300, 404, 500])
    func noSuccessForNon2xx(statusCode: Int) {
        let sut = Self.httpResponse(statusCode: statusCode)

        #expect(!sut.isSuccessHTTPResponse)
    }

    @Test("Is not success when response is not HTTP")
    func noSuccessForNonHTTPResponse() {
        let sut = URLResponse(url: Self.testURL, mimeType: nil, expectedContentLength: 0, textEncodingName: nil)

        #expect(!sut.isSuccessHTTPResponse)
    }

    @Test("Is server error for 5xx status code", arguments: [500, 599])
    func serverErrorFor5xx(statusCode: Int) {
        let sut = Self.httpResponse(statusCode: statusCode)

        #expect(sut.isServerErrorHTTPResponse)
    }

    @Test("Is not server error for non-5xx status code", arguments: [499, 600])
    func noServerErrorForNon5xx(statusCode: Int) {
        let sut = Self.httpResponse(statusCode: statusCode)

        #expect(!sut.isServerErrorHTTPResponse)
    }

    @Test("Is not server error when response is not HTTP")
    func noServerErrorForNonHTTPResponse() {
        let sut = URLResponse(url: Self.testURL, mimeType: nil, expectedContentLength: 0, textEncodingName: nil)

        #expect(!sut.isServerErrorHTTPResponse)
    }
}
