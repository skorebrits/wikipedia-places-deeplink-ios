//
//  URLResponse+Validate.swift
//  Networking
//
//  Created by Sander Korebrits on 07/12/2026.
//

import Foundation

extension URLResponse {

    var isSuccessHTTPResponse: Bool {
        hasHTTPStatusCode(in: 200..<300)
    }

    var isServerErrorHTTPResponse: Bool {
        hasHTTPStatusCode(in: 500..<600)
    }

    private func hasHTTPStatusCode(in range: Range<Int>) -> Bool {
        guard let httpResponse = self as? HTTPURLResponse else {
            return false
        }

        return range.contains(httpResponse.statusCode)
    }
}
