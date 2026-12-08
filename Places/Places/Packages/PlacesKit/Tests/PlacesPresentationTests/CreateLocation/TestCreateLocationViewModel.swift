//
//  TestCreateLocationViewModel.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Testing
import Foundation
import PlacesDomain

@testable import PlacesPresentation

struct TestCreateLocationViewModel {

    private let strings = CreateLocationStrings(locale: Locale(identifier: "en_US"))

    private func makeSUT(onSave: @escaping (Location) async -> Void = { _ in }) -> CreateLocationViewModel {
        CreateLocationViewModel(strings: strings, onSave: onSave)
    }

    @Test("Starts without errors and can't save")
    func startsEmpty() {
        let sut = makeSUT()

        #expect(sut.nameFieldViewData.error == nil)
        #expect(sut.latitudeFieldViewData.error == nil)
        #expect(sut.longitudeFieldViewData.error == nil)
        #expect(!sut.canSave)
    }

    @Test("Shows the hints with the valid ranges")
    func showsHints() {
        let sut = makeSUT()

        #expect(sut.latitudeFieldViewData.hint == strings.createHintLatitude)
        #expect(sut.longitudeFieldViewData.hint == strings.createHintLongitude)
        #expect(sut.latitudeFieldViewData.isNumeric)
        #expect(!sut.nameFieldViewData.isNumeric)
    }

    @Test("Can save with valid input")
    func canSave() {
        let sut = makeSUT()

        sut.name = "Home"
        sut.latitude = "52.37"
        sut.longitude = "4.89"

        #expect(sut.canSave)
    }

    @Test("Shows no errors before anything is typed")
    func noErrorsWithoutTyping() {
        let sut = makeSUT()

        sut.name = ""
        sut.latitude = ""
        sut.longitude = ""

        #expect(sut.nameFieldViewData.error == nil)
        #expect(sut.latitudeFieldViewData.error == nil)
        #expect(sut.longitudeFieldViewData.error == nil)
    }

    @Test("Shows errors after typed input is cleared")
    func errorsAfterClearing() {
        let sut = makeSUT()

        sut.name = "H"
        sut.latitude = "5"
        sut.longitude = "4"
        sut.name = ""
        sut.latitude = ""
        sut.longitude = ""

        #expect(sut.nameFieldViewData.error == strings.createErrorName)
        #expect(sut.latitudeFieldViewData.error == strings.createErrorLatitude)
        #expect(sut.longitudeFieldViewData.error == strings.createErrorLongitude)
    }

    @Test("Shows an error for a blank name")
    func nameError() {
        let sut = makeSUT()

        sut.name = "   "

        #expect(sut.nameFieldViewData.error == strings.createErrorName)
    }

    @Test("Has no hint for the name")
    func noNameHint() {
        let sut = makeSUT()

        #expect(sut.nameFieldViewData.hint == nil)
    }

    @Test("Accepts latitudes from -90 to 90", arguments: ["-90", "0", "52.37", "52,37", " 90 "])
    func validLatitude(text: String) {
        let sut = makeSUT()

        sut.latitude = text

        #expect(sut.latitudeFieldViewData.error == nil)
    }

    @Test("Rejects latitudes outside -90 to 90", arguments: ["-90.1", "90.0001", "abc", "inf", "nan"])
    func invalidLatitude(text: String) {
        let sut = makeSUT()

        sut.latitude = text

        #expect(sut.latitudeFieldViewData.error == strings.createErrorLatitude)
    }

    @Test("Accepts longitudes from -180 to 180", arguments: ["-180", "0", "4.89", "4,89", "180"])
    func validLongitude(text: String) {
        let sut = makeSUT()

        sut.longitude = text

        #expect(sut.longitudeFieldViewData.error == nil)
    }

    @Test("Rejects longitudes outside -180 to 180", arguments: ["-180.1", "180.1", "4.8.9"])
    func invalidLongitude(text: String) {
        let sut = makeSUT()

        sut.longitude = text

        #expect(sut.longitudeFieldViewData.error == strings.createErrorLongitude)
    }

    @Test("Can't save when one field is invalid")
    func cannotSaveWithInvalidField() {
        let sut = makeSUT()

        sut.name = "Home"
        sut.latitude = "91"
        sut.longitude = "4.89"

        #expect(!sut.canSave)
    }

    @Test("Saves a user created location")
    func savesLocation() async throws {
        var saved: [Location] = []
        let sut = makeSUT { saved.append($0) }
        sut.name = "  Home "
        sut.latitude = "52,37"
        sut.longitude = "-4.89"

        await sut.save()

        let location = try #require(saved.first)
        #expect(location.name == "Home")
        #expect(location.latitude == 52.37)
        #expect(location.longitude == -4.89)
        #expect(location.userCreated)
    }

    @Test("Saves only once while saving")
    func savesOnce() async {
        var saveCount = 0
        var canSaveWhileSaving: Bool?
        var sut: CreateLocationViewModel?
        sut = makeSUT { _ in
            saveCount += 1
            canSaveWhileSaving = sut?.canSave
            await sut?.save()
        }
        sut?.name = "Home"
        sut?.latitude = "52.37"
        sut?.longitude = "4.89"

        await sut?.save()

        #expect(saveCount == 1)
        #expect(canSaveWhileSaving == false)
        #expect(sut?.canSave == true)
    }

    @Test("Has no changes when empty")
    func hasNoChanges() {
        let sut = makeSUT()

        #expect(!sut.hasChanges)
    }

    @Test("Has changes after typing in any field")
    func hasChanges() {
        let name = makeSUT()
        let latitude = makeSUT()
        let longitude = makeSUT()

        name.name = "H"
        latitude.latitude = "5"
        longitude.longitude = "4"

        #expect(name.hasChanges)
        #expect(latitude.hasChanges)
        #expect(longitude.hasChanges)
    }

    @Test("Rounds coordinates to 6 decimals")
    func roundsCoordinates() async throws {
        var saved: [Location] = []
        let sut = makeSUT { saved.append($0) }
        sut.name = "Home"
        sut.latitude = "52.1234567"
        sut.longitude = "-4.1234564"

        await sut.save()

        let location = try #require(saved.first)
        #expect(location.latitude == 52.123457)
        #expect(location.longitude == -4.123456)
    }

    @Test("Saves nothing with invalid input")
    func savesNothing() async {
        var saved: [Location] = []
        let sut = makeSUT { saved.append($0) }
        sut.name = "Home"

        await sut.save()

        #expect(saved.isEmpty)
    }
}
