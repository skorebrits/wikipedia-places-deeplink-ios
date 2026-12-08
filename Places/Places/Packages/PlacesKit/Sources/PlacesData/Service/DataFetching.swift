//
//  DataFetching.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Foundation

protocol DataFetching: Sendable {
    func fetchData(url: URL) async throws -> Data
}
