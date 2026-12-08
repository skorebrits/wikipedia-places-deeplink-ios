//
//  TestCreateLocationView.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Testing
import Foundation
import ViewInspector

@testable import PlacesPresentation

struct TestCreateLocationView {

    private let strings = CreateLocationStrings(locale: Locale(identifier: "en_US"))

    private func makeSUT() -> CreateLocationView {
        CreateLocationView(strings: strings) { _ in }
    }

    @Test("Shows a field for the name, latitude and longitude")
    func showsFields() throws {
        let sut = makeSUT()

        #expect(try sut.inspect().findAll(InputFieldView.self).count == 3)
    }

    @Test("Disables save until the input is valid")
    func disablesSave() throws {
        let sut = makeSUT()

        #expect(try sut.inspect().find(button: strings.createButtonSave).isDisabled())
    }

    @Test("Enables save with valid input")
    func enablesSave() throws {
        let sut = makeSUT()
        let fields = try sut.inspect().findAll(ViewType.TextField.self)

        try fields[0].setInput("Home")
        try fields[1].setInput("52.37")
        try fields[2].setInput("4.89")

        #expect(try !sut.inspect().find(button: strings.createButtonSave).isDisabled())
    }
}
