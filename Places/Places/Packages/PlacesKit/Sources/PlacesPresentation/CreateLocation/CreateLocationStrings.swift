//
//  CreateLocationStrings.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Foundation

struct CreateLocationStrings {
    let createTitle: String
    let createLabelName: String
    let createLabelLatitude: String
    let createLabelLongitude: String
    let createHintLatitude: String
    let createHintLongitude: String
    let createErrorName: String
    let createErrorLatitude: String
    let createErrorLongitude: String
    let createButtonSave: String
    let createButtonCancel: String

    init(locale: Locale = .current) {
        createTitle = String(localized: "create.title", in: .module, locale: locale)
        createLabelName = String(localized: "create.label.name", in: .module, locale: locale)
        createLabelLatitude = String(localized: "create.label.latitude", in: .module, locale: locale)
        createLabelLongitude = String(localized: "create.label.longitude", in: .module, locale: locale)
        createHintLatitude = String(localized: "create.hint.latitude", in: .module, locale: locale)
        createHintLongitude = String(localized: "create.hint.longitude", in: .module, locale: locale)
        createErrorName = String(localized: "create.error.name", in: .module, locale: locale)
        createErrorLatitude = String(localized: "create.error.latitude", in: .module, locale: locale)
        createErrorLongitude = String(localized: "create.error.longitude", in: .module, locale: locale)
        createButtonSave = String(localized: "create.button.save", in: .module, locale: locale)
        createButtonCancel = String(localized: "create.button.cancel", in: .module, locale: locale)
    }
}
