//
//  TestErrorView.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Testing
import ViewInspector

@testable import PlacesPresentation

struct TestErrorView {

    private let viewData = ErrorView.ViewData(title: "Title", message: "Message", retry: "Retry")

    @Test("Shows the title and message")
    func showsTexts() throws {
        let sut = ErrorView(viewData: viewData) { }

        #expect(throws: Never.self) { try sut.inspect().find(text: "Title") }
        #expect(throws: Never.self) { try sut.inspect().find(text: "Message") }
    }

    @Test("Calls retry when the button is tapped")
    func callsRetry() throws {
        var retried = false
        let sut = ErrorView(viewData: viewData) { retried = true }

        try sut.inspect().find(button: "Retry").tap()

        #expect(retried)
    }
}
