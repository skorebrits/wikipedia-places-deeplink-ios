//
//  CreateLocationViewModel.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Foundation
import Observation
import PlacesDomain

@Observable
final class CreateLocationViewModel {

    let strings: CreateLocationStrings

    var name = "" {
        didSet { if !name.isEmpty { isNameEdited = true } }
    }
    var latitude = "" {
        didSet { if !latitude.isEmpty { isLatitudeEdited = true } }
    }
    var longitude = "" {
        didSet { if !longitude.isEmpty { isLongitudeEdited = true } }
    }

    var nameFieldViewData: InputFieldView.ViewData {
        InputFieldView.ViewData(
            label: strings.createLabelName,
            hint: nil,
            error: isNameEdited && validName == nil ? strings.createErrorName : nil,
            isNumeric: false
        )
    }

    var latitudeFieldViewData: InputFieldView.ViewData {
        InputFieldView.ViewData(
            label: strings.createLabelLatitude,
            hint: strings.createHintLatitude,
            error: isLatitudeEdited && validLatitude == nil ? strings.createErrorLatitude : nil,
            isNumeric: true
        )
    }

    var longitudeFieldViewData: InputFieldView.ViewData {
        InputFieldView.ViewData(
            label: strings.createLabelLongitude,
            hint: strings.createHintLongitude,
            error: isLongitudeEdited && validLongitude == nil ? strings.createErrorLongitude : nil,
            isNumeric: true
        )
    }

    var canSave: Bool {
        !isSaving && validName != nil && validLatitude != nil && validLongitude != nil
    }

    var hasChanges: Bool {
        !name.isEmpty || !latitude.isEmpty || !longitude.isEmpty
    }

    private let onSave: (Location) async -> Void
    private var isSaving = false
    private var isNameEdited = false
    private var isLatitudeEdited = false
    private var isLongitudeEdited = false

    private var validName: String? {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? nil : trimmed
    }

    private var validLatitude: Double? {
        number(from: latitude, in: -90...90)
    }

    private var validLongitude: Double? {
        number(from: longitude, in: -180...180)
    }

    init(strings: CreateLocationStrings = CreateLocationStrings(), onSave: @escaping (Location) async -> Void) {
        self.strings = strings
        self.onSave = onSave
    }

    func save() async {
        guard !isSaving, let name = validName, let latitude = validLatitude, let longitude = validLongitude else {
            return
        }
        isSaving = true
        defer { isSaving = false }
        let location = Location(
            name: name,
            longitude: longitude,
            latitude: latitude,
            createDate: Date(),
            userCreated: true
        )
        await onSave(location)
    }

    private func number(from text: String, in range: ClosedRange<Double>) -> Double? {
        let normalized = text
            .trimmingCharacters(in: .whitespaces)
            .replacingOccurrences(of: ",", with: ".")
        guard let value = Double(normalized), range.contains(value) else { return nil }
        // 6 decimals (~11 cm) is more precise than phone GPS and the common limit in APIs.
        return (value * 1_000_000).rounded() / 1_000_000
    }
}
