//
//  StubDataFetching.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Foundation

@testable import PlacesData

actor StubDataFetching: DataFetching {

    static let testURL = URL(string: "https://example.com/locations.json")!

    private let result: Result<Data, any Error>
    private(set) var requestedURLs: [URL] = []

    init(jsonData: Data) {
        result = .success(jsonData)
    }

    init(error: any Error) {
        result = .failure(error)
    }

    func fetchData(url: URL) async throws -> Data {
        requestedURLs.append(url)
        return try result.get()
    }
}
