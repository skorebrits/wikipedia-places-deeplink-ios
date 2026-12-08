//
//  TestPlacesStrings.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Testing
import Foundation

@testable import PlacesPresentation

struct TestPlacesStrings {

    @Test("Uses English texts")
    func english() {
        let sut = PlacesStrings(locale: Locale(identifier: "en_US"))

        #expect(sut.placesTitle == "Places")
        #expect(sut.errorTitleOffline == "You're offline")
    }

    @Test("Uses Dutch texts")
    func dutch() {
        let sut = PlacesStrings(locale: Locale(identifier: "nl_NL"))

        #expect(sut.placesTitle == "Plaatsen")
        #expect(sut.errorTitleOffline == "Je bent offline")
    }

    @Test("Falls back for a language without translations")
    func fallback() {
        let sut = PlacesStrings(locale: Locale(identifier: "ja_JP"))

        #expect(!sut.placesTitle.isEmpty)
        #expect(sut.placesTitle != "places.title")
    }
}
