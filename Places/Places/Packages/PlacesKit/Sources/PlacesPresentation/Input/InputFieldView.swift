//
//  InputFieldView.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import SwiftUI

struct InputFieldView: View {

    struct ViewData: Equatable {
        let label: String
        let hint: String?
        let error: String?
        let isNumeric: Bool
    }

    let viewData: ViewData
    @Binding var text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            TextField(viewData.label, text: $text)
                .keyboardType(viewData.isNumeric ? .numbersAndPunctuation : .default)
                .autocorrectionDisabled(viewData.isNumeric)
                .accessibilityHint(viewData.error ?? viewData.hint ?? "")
                .onChange(of: viewData.error) { _, error in
                    guard let error else { return }
                    AccessibilityNotification.Announcement(error).post()
                }
            if let hint = viewData.hint {
                Text(hint)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .accessibilityHidden(true)
            }
            if let error = viewData.error {
                Label(error, systemImage: "exclamationmark.circle")
                    .font(.footnote)
                    .foregroundStyle(.red)
                    .accessibilityHidden(true)
            }
        }
    }
}

#Preview {
    @Previewable @State var text = "100"
    Form {
        InputFieldView(
            viewData: .init(
                label: "Latitude",
                hint: "Between -90 and 90",
                error: "Enter a valid number between -90 and 90, for example 52.37",
                isNumeric: true
            ),
            text: $text
        )
    }
}
