//
//  Location.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Foundation

public struct Location: Sendable, Hashable, Identifiable {
    public let id: UUID
    public let name: String?
    public let longitude: Double
    public let latitude: Double
    public let createDate: Date
    public let userCreated: Bool

    public init(
        id: UUID = UUID(),
        name: String?,
        longitude: Double,
        latitude: Double,
        createDate: Date,
        userCreated: Bool
    ) {
        self.id = id
        self.name = name
        self.longitude = longitude
        self.latitude = latitude
        self.createDate = createDate
        self.userCreated = userCreated
    }
}
