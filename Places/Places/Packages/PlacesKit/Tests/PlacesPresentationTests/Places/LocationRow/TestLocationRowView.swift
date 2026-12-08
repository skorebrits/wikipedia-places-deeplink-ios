//
//  TestLocationRowView.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Testing
import Foundation
import ViewInspector

@testable import PlacesPresentation

struct TestLocationRowView {

    private let sut = LocationRowView(
        viewData: .init(
            id: UUID(),
            name: "Amsterdam",
            coordinate: "Lat 52.3547 · Lon 4.8339",
            accessibilityLabel: "Amsterdam, latitude 52.3547, longitude 4.8339",
            accessibilityHint: "Opens the place in Wikipedia"
        )
    )

    @Test("Shows the name and coordinate")
    func showsTexts() throws {
        #expect(throws: Never.self) { try sut.inspect().find(text: "Amsterdam") }
        #expect(throws: Never.self) { try sut.inspect().find(text: "Lat 52.3547 · Lon 4.8339") }
    }

    @Test("Reads the row as one VoiceOver label")
    func accessibilityLabel() throws {
        let label = try sut.inspect().vStack().accessibilityLabel().string()

        #expect(label == "Amsterdam, latitude 52.3547, longitude 4.8339")
    }

    @Test("Has a VoiceOver hint")
    func accessibilityHint() throws {
        let hint = try sut.inspect().vStack().accessibilityHint().string()

        #expect(hint == "Opens the place in Wikipedia")
    }
}
