//
//  LocationRowView.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import SwiftUI

struct LocationRowView: View {

    struct ViewData: Identifiable, Equatable {
        let id: UUID
        let name: String
        let coordinate: String
        let accessibilityLabel: String
        let accessibilityHint: String
    }

    let viewData: ViewData

    var body: some View {
        VStack(alignment: .leading) {
            Text(viewData.name)
            Text(viewData.coordinate)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(viewData.accessibilityLabel)
        .accessibilityHint(viewData.accessibilityHint)
    }
}

#Preview {
    List {
        LocationRowView(
            viewData: .init(
                id: UUID(),
                name: "Amsterdam",
                coordinate: "Lat 52.3547 · Lon 4.8339",
                accessibilityLabel: "Amsterdam, latitude 52.3547, longitude 4.8339",
                accessibilityHint: "Opens the place in Wikipedia"
            )
        )
        LocationRowView(
            viewData: .init(
                id: UUID(),
                name: "Llanfairpwllgwyngyllgogerychwyrndrobwllllantysiliogogogoch",
                coordinate: "Lat 53.2240 · Lon -4.1983",
                accessibilityLabel: "Llanfairpwllgwyngyll, latitude 53.2240, longitude -4.1983",
                accessibilityHint: "Opens the place in Wikipedia"
            )
        )
    }
}
