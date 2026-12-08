//
//  TestLoadingView.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Testing
import ViewInspector

@testable import PlacesPresentation

struct TestLoadingView {

    @Test("Shows the message")
    func showsMessage() throws {
        let sut = LoadingView(viewData: .init(message: "Loading"))

        #expect(throws: Never.self) { try sut.inspect().find(text: "Loading") }
    }
}
