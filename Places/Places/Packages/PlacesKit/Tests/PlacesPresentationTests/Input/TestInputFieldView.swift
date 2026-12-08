//
//  TestInputFieldView.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Testing
import SwiftUI
import ViewInspector

@testable import PlacesPresentation

struct TestInputFieldView {

    private func makeSUT(hint: String? = "Between -90 and 90", error: String?) -> InputFieldView {
        InputFieldView(
            viewData: .init(label: "Latitude", hint: hint, error: error, isNumeric: true),
            text: .constant("")
        )
    }

    @Test("Shows the hint")
    func showsHint() {
        let sut = makeSUT(error: nil)

        #expect(throws: Never.self) { try sut.inspect().find(text: "Between -90 and 90") }
    }

    @Test("Shows no hint when there is none")
    func showsNoHint() {
        let sut = makeSUT(hint: nil, error: nil)

        #expect(throws: (any Error).self) { try sut.inspect().find(text: "Between -90 and 90") }
    }

    @Test("Shows no error when the input is valid")
    func showsNoError() {
        let sut = makeSUT(error: nil)

        #expect(throws: (any Error).self) { try sut.inspect().find(text: "Enter a number") }
    }

    @Test("Shows the error")
    func showsError() {
        let sut = makeSUT(error: "Enter a number")

        #expect(throws: Never.self) { try sut.inspect().find(text: "Enter a number") }
    }

    @Test("Reads the error as VoiceOver hint, otherwise the hint")
    func accessibilityHint() throws {
        let valid = try makeSUT(error: nil).inspect().find(ViewType.TextField.self).accessibilityHint().string()
        let invalid = try makeSUT(error: "Enter a number").inspect().find(ViewType.TextField.self)
            .accessibilityHint().string()

        #expect(valid == "Between -90 and 90")
        #expect(invalid == "Enter a number")
    }
}
