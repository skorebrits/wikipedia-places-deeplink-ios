//
//  TestCreateLocationStrings.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Testing
import Foundation

@testable import PlacesPresentation

struct TestCreateLocationStrings {

    @Test("Uses English texts")
    func english() {
        let sut = CreateLocationStrings(locale: Locale(identifier: "en_US"))

        #expect(sut.createTitle == "New place")
        #expect(sut.createHintLatitude == "Between -90 and 90")
        #expect(
            sut.createErrorLatitude
                == "Enter a valid number between -90 and 90, for example 52.37"
        )
    }

    @Test("Uses Dutch texts")
    func dutch() {
        let sut = CreateLocationStrings(locale: Locale(identifier: "nl_NL"))

        #expect(sut.createTitle == "Nieuwe plaats")
        #expect(sut.createHintLatitude == "Tussen -90 en 90")
        #expect(
            sut.createErrorLatitude
                == "Vul een geldig getal tussen -90 en 90 in, bijvoorbeeld 52,37"
        )
    }
}
