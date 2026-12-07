//
//  DataService.swift
//  Networking
//
//  Created by Sander Korebrits on 07/12/2026.
//

import Foundation

public struct DataService: Sendable {

    private let urlSession: any IsURLSession

    public init(urlSession: any IsURLSession = URLSession.shared) {
        self.urlSession = urlSession
    }

    public func fetchData(url: URL) async throws -> Data {
        let (data, response) = try await data(for: url)

        guard !response.isServerErrorHTTPResponse else {
            throw NetworkingError.server
        }

        guard response.isSuccessHTTPResponse else {
            throw NetworkingError.invalidHTTPResponse
        }

        return data
    }

    private func data(for url: URL) async throws -> (Data, URLResponse) {
        do {
            return try await urlSession.data(for: URLRequest(url: url), delegate: nil)
        } catch let error as CancellationError {
            throw error
        } catch let error as URLError where error.code == .cancelled {
            throw CancellationError()
        } catch {
            throw NetworkingError(error: error)
        }
    }
}
