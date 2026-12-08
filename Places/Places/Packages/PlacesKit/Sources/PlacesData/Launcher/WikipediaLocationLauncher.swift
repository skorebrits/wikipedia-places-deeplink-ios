//
//  WikipediaLocationLauncher.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import PlacesDomain
import UIKit

public struct WikipediaLocationLauncher: LocationLauncher {

    private let urlOpener: any URLOpener

    public init() {
        self.init(urlOpener: UIApplication.shared)
    }

    init(urlOpener: any URLOpener) {
        self.urlOpener = urlOpener
    }

    public func launch(location: Location) async -> Bool {
        guard let url = WikipediaURLMapper.map(location: location), urlOpener.canOpenURL(url) else { return false }
        return await urlOpener.open(url, options: [:])
    }
}
