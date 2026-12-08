//
//  PlacesViewModel.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import Foundation
import Observation
import PlacesDomain

@Observable
final class PlacesViewModel {

    let strings: PlacesStrings
    let loadingViewData: LoadingView.ViewData
    private(set) var state: PlacesState = .loading
    private(set) var myPlaceRows: [LocationRowView.ViewData] = []
    private(set) var suggestedRows: [LocationRowView.ViewData] = []
    var isShowingWikipediaAlert = false
    var isShowingCreateLocation = false

    var isAddLocationButtonEnabled: Bool {
        state == .listLocations
    }

    private let repository: any LocationsRepository
    private let launcher: any LocationLauncher
    private var locations: [Location] = []

    init(
        repository: any LocationsRepository,
        launcher: any LocationLauncher,
        strings: PlacesStrings = PlacesStrings()
    ) {
        self.repository = repository
        self.launcher = launcher
        self.strings = strings
        self.loadingViewData = LoadingView.ViewData(message: strings.placesLoading)
    }

    func load() async {
        state = .loading
        do {
            try await repository.load()
            await updateRows()
            state = .listLocations
        } catch is CancellationError {
            state = .error(errorViewData(title: strings.errorTitleCancelled, message: strings.errorMessageCancelled))
        } catch let error as PlacesError {
            state = .error(errorViewData(for: error))
        } catch {
            state = .error(errorViewData(for: .unknown))
        }
    }

    func add(location: Location) async {
        await repository.save(location: location)
        await updateRows()
        state = .listLocations
    }

    func deleteMyPlaces(at offsets: IndexSet) async {
        let ids = offsets.map { myPlaceRows[$0].id }
        for id in ids {
            await repository.delete(id: id)
        }
        await updateRows()
    }

    func launch(id: LocationRowView.ViewData.ID) async {
        guard let location = locations.first(where: { $0.id == id }) else { return }
        guard launcher.canLaunch(location: location) else {
            isShowingWikipediaAlert = true
            return
        }
        await launcher.launch(location: location)
    }

    private func updateRows() async {
        locations = await repository.locations
        myPlaceRows = locations.filter(\.userCreated).map { row(for: $0) }
        suggestedRows = locations.filter { !$0.userCreated }.map { row(for: $0) }
    }

    private func row(for location: Location) -> LocationRowView.ViewData {
        let style = FloatingPointFormatStyle<Double>(locale: strings.locale)
            .precision(.fractionLength(4))
        let latitude: String = style.format(location.latitude)
        let longitude: String = style.format(location.longitude)
        let name = location.name ?? strings.placesNameUnnamed

        return LocationRowView.ViewData(
            id: location.id,
            name: name,
            coordinate: String(format: strings.placesCoordinate, latitude, longitude),
            accessibilityLabel: String(
                format: strings.placesCoordinateAccessibility,
                name,
                latitude,
                longitude
            ),
            accessibilityHint: strings.placesRowHint
        )
    }

    private func errorViewData(for error: PlacesError) -> ErrorView.ViewData {
        switch error {
        case .offline:
            errorViewData(title: strings.errorTitleOffline, message: strings.errorMessageOffline)
        case .server:
            errorViewData(title: strings.errorTitleServer, message: strings.errorMessageServer)
        case .unknown:
            errorViewData(title: strings.errorTitleUnknown, message: strings.errorMessageUnknown)
        }
    }

    private func errorViewData(title: String, message: String) -> ErrorView.ViewData {
        ErrorView.ViewData(title: title, message: message, retry: strings.errorRetry)
    }
}
