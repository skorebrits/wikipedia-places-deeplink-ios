//
//  IsURLSession.swift
//  Networking
//
//  Created by Sander Korebrits on 07/12/2026.
//

import Foundation

public protocol IsURLSession: Sendable {
    func data(for request: URLRequest, delegate: (any URLSessionTaskDelegate)?) async throws -> (Data, URLResponse)
}
