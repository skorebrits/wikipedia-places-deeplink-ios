//
//  StubURLOpener.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import UIKit

@testable import PlacesData

final class StubURLOpener: URLOpener {

    private let canOpen: Bool
    private(set) var openedURLs: [URL] = []

    init(canOpen: Bool) {
        self.canOpen = canOpen
    }

    func canOpenURL(_ url: URL) -> Bool {
        canOpen
    }

    func open(_ url: URL, options: [UIApplication.OpenExternalURLOptionsKey: Any]) async -> Bool {
        openedURLs.append(url)
        return true
    }
}
