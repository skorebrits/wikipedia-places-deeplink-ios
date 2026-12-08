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

    func canLaunch(location: Location) -> Bool {
        canLaunch
    }

    func launch(location: Location) async {
        launchedLocations.append(location)
    }
}
