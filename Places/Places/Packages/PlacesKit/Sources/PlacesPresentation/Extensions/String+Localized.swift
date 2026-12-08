//
//  String+Localized.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Foundation

extension String {

    init(localized key: String.LocalizationValue, in bundle: Bundle, locale: Locale = .current) {
        let description = LocalizedStringResource.BundleDescription.atURL(bundle.bundleURL)
        var resource = LocalizedStringResource(key, bundle: description)
        resource.locale = locale
        self = String(localized: resource)
    }
}
