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

    public func canLaunch(location: Location) -> Bool {
        guard let url = WikipediaURLMapper.map(location: location) else { return false }
        return urlOpener.canOpenURL(url)
    }

    public func launch(location: Location) async {
        guard let url = WikipediaURLMapper.map(location: location), urlOpener.canOpenURL(url) else { return }
        _ = await urlOpener.open(url, options: [:])
    }
}
