//
//  CreateLocationView.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import PlacesDomain
import SwiftUI

struct CreateLocationView: View {

    private enum Field {
        case name, latitude, longitude
    }

    @State private var viewModel: CreateLocationViewModel
    @FocusState private var focusedField: Field?
    @Environment(\.dismiss) private var dismiss

    init(strings: CreateLocationStrings = CreateLocationStrings(), onSave: @escaping (Location) async -> Void) {
        _viewModel = State(initialValue: CreateLocationViewModel(strings: strings, onSave: onSave))
    }

    var body: some View {
        NavigationStack {
            Form {
                InputFieldView(viewData: viewModel.nameFieldViewData, text: $viewModel.name)
                    .focused($focusedField, equals: .name)
                    .submitLabel(.next)
                    .onSubmit { focusedField = .latitude }
                InputFieldView(viewData: viewModel.latitudeFieldViewData, text: $viewModel.latitude)
                    .focused($focusedField, equals: .latitude)
                    .submitLabel(.next)
                    .onSubmit { focusedField = .longitude }
                InputFieldView(viewData: viewModel.longitudeFieldViewData, text: $viewModel.longitude)
                    .focused($focusedField, equals: .longitude)
                    .submitLabel(.done)
                    .onSubmit {
                        guard viewModel.canSave else { return }
                        save()
                    }
            }
            .navigationTitle(viewModel.strings.createTitle)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(viewModel.strings.createButtonCancel) {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(viewModel.strings.createButtonSave) {
                        save()
                    }
                    .disabled(!viewModel.canSave)
                }
            }
        }
        .interactiveDismissDisabled(viewModel.hasChanges)
    }

    private func save() {
        Task {
            await viewModel.save()
            dismiss()
        }
    }
}

#Preview {
    CreateLocationView { _ in }
}

#Preview("Dutch") {
    CreateLocationView(strings: CreateLocationStrings(locale: Locale(identifier: "nl_NL"))) { _ in }
}
