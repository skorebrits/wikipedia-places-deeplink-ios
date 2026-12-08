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
    private(set) var rows: [LocationRowView.ViewData] = []

    private let repository: any LocationsRepository

    init(repository: any LocationsRepository, strings: PlacesStrings = PlacesStrings()) {
        self.repository = repository
        self.strings = strings
        self.loadingViewData = LoadingView.ViewData(message: strings.placesLoading)
    }

    func load() async {
        state = .loading
        do {
            try await repository.load()
            let locations = await repository.locations
            rows = locations.map { row(for: $0) }
            state = .listLocations
        } catch is CancellationError {
            state = .error(errorViewData(title: strings.errorTitleCancelled, message: strings.errorMessageCancelled))
        } catch let error as PlacesError {
            state = .error(errorViewData(for: error))
        } catch {
            state = .error(errorViewData(for: .unknown))
        }
    }

    private func row(for location: Location) -> LocationRowView.ViewData {
        let style = FloatingPointFormatStyle<Double>(locale: strings.locale)
            .precision(.fractionLength(4))
        let latitude: String = style.format(location.latitude)
        let longitude: String = style.format(location.longitude)

        return LocationRowView.ViewData(
            id: location.id,
            name: location.name,
            coordinate: String(format: strings.placesCoordinate, latitude, longitude),
            accessibilityLabel: String(
                format: strings.placesCoordinateAccessibility,
                location.name,
                latitude,
                longitude
            )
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
