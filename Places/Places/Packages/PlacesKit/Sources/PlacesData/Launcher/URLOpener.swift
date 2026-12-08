//
//  URLOpener.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import UIKit

@MainActor
protocol URLOpener {
    func canOpenURL(_ url: URL) -> Bool
    func open(_ url: URL, options: [UIApplication.OpenExternalURLOptionsKey: Any]) async -> Bool
}
