//
//  PlacesView.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import PlacesDomain
import SwiftUI

public struct PlacesView: View {

    @State private var viewModel: PlacesViewModel

    public init(repository: any LocationsRepository, strings: PlacesStrings = PlacesStrings()) {
        _viewModel = State(initialValue: PlacesViewModel(repository: repository, strings: strings))
    }

    public var body: some View {
        NavigationStack {
            content
                .navigationTitle(viewModel.strings.placesTitle)
        }
        .task {
            await viewModel.load()
        }
        .onChange(of: viewModel.state) { _, state in
            switch state {
            case .loading:
                break
            case .error(let viewData):
                AccessibilityNotification.ScreenChanged("\(viewData.title). \(viewData.message)").post()
            case .listLocations:
                AccessibilityNotification.ScreenChanged().post()
            }
        }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .loading:
            LoadingView(viewData: viewModel.loadingViewData)
        case .error(let viewData):
            ErrorView(viewData: viewData) {
                Task { await viewModel.load() }
            }
        case .listLocations:
            List(viewModel.rows) { row in
                LocationRowView(viewData: row)
            }
        }
    }
}

#Preview("Locations") {
    PlacesView(repository: PreviewLocationsRepository(locations: .preview))
}

#Preview("Offline") {
    PlacesView(repository: PreviewLocationsRepository(error: PlacesError.offline))
}

#Preview("Dutch") {
    PlacesView(
        repository: PreviewLocationsRepository(locations: .preview),
        strings: PlacesStrings(locale: Locale(identifier: "nl_NL"))
    )
}
