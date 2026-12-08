//
//  PreviewLocationLauncher.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import PlacesDomain

final class PreviewLocationLauncher: LocationLauncher {

    private let canLaunch: Bool
    private(set) var launchedLocations: [Location] = []

    init(canLaunch: Bool = true) {
        self.canLaunch = canLaunch
    }

    func launch(location: Location) async -> Bool {
        guard canLaunch else { return false }
        launchedLocations.append(location)
        return true
    }
}
