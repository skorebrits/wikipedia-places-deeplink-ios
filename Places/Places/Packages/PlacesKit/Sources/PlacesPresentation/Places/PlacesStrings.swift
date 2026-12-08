//
//  PlacesStrings.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Foundation

public struct PlacesStrings {
    let locale: Locale
    let placesTitle: String
    let placesLoading: String
    let placesCoordinate: String
    let placesCoordinateAccessibility: String
    let placesRowHint: String
    let placesNameUnnamed: String
    let placesButtonAdd: String
    let placesSectionMine: String
    let placesSectionSuggested: String
    let errorTitleOffline: String
    let errorMessageOffline: String
    let errorTitleServer: String
    let errorMessageServer: String
    let errorTitleUnknown: String
    let errorMessageUnknown: String
    let errorTitleCancelled: String
    let errorMessageCancelled: String
    let errorRetry: String
    let alertTitleWikipedia: String
    let alertButtonOk: String

    public init(locale: Locale = .current) {
        self.locale = locale
        placesTitle = String(localized: "places.title", in: .module, locale: locale)
        placesLoading = String(localized: "places.loading", in: .module, locale: locale)
        placesCoordinate = String(localized: "places.coordinate", in: .module, locale: locale)
        placesCoordinateAccessibility = String(
            localized: "places.coordinate.accessibility",
            in: .module,
            locale: locale
        )
        placesRowHint = String(localized: "places.row.hint", in: .module, locale: locale)
        placesNameUnnamed = String(localized: "places.name.unnamed", in: .module, locale: locale)
        placesButtonAdd = String(localized: "places.button.add", in: .module, locale: locale)
        placesSectionMine = String(localized: "places.section.mine", in: .module, locale: locale)
        placesSectionSuggested = String(localized: "places.section.suggested", in: .module, locale: locale)
        errorTitleOffline = String(localized: "error.title.offline", in: .module, locale: locale)
        errorMessageOffline = String(localized: "error.message.offline", in: .module, locale: locale)
        errorTitleServer = String(localized: "error.title.server", in: .module, locale: locale)
        errorMessageServer = String(localized: "error.message.server", in: .module, locale: locale)
        errorTitleUnknown = String(localized: "error.title.unknown", in: .module, locale: locale)
        errorMessageUnknown = String(localized: "error.message.unknown", in: .module, locale: locale)
        errorTitleCancelled = String(localized: "error.title.cancelled", in: .module, locale: locale)
        errorMessageCancelled = String(localized: "error.message.cancelled", in: .module, locale: locale)
        errorRetry = String(localized: "error.retry", in: .module, locale: locale)
        alertTitleWikipedia = String(localized: "alert.title.wikipedia", in: .module, locale: locale)
        alertButtonOk = String(localized: "alert.button.ok", in: .module, locale: locale)
    }
}
