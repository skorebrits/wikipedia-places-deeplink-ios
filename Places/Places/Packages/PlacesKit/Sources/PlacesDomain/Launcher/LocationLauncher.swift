//
//  LocationLauncher.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

@MainActor
public protocol LocationLauncher {
    func launch(location: Location) async -> Bool
}
