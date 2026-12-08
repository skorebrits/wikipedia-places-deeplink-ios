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

    public init(
        repository: any LocationsRepository,
        launcher: any LocationLauncher,
        strings: PlacesStrings = PlacesStrings()
    ) {
        _viewModel = State(
            initialValue: PlacesViewModel(repository: repository, launcher: launcher, strings: strings)
        )
    }

    public var body: some View {
        NavigationStack {
            content
                .navigationTitle(viewModel.strings.placesTitle)
                .alert(viewModel.strings.alertTitleWikipedia, isPresented: $viewModel.isShowingWikipediaAlert) {
                    Button(viewModel.strings.alertButtonOk) { }
                }
                .toolbar {
                    ToolbarSpacer(.flexible, placement: .bottomBar)
                    ToolbarItem(placement: .bottomBar) {
                        Button(viewModel.strings.placesButtonAdd, systemImage: "plus") {
                            viewModel.isShowingCreateLocation = true
                        }
                        .disabled(!viewModel.isAddLocationButtonEnabled)
                    }
                }
                .sheet(isPresented: $viewModel.isShowingCreateLocation) {
                    CreateLocationView(strings: CreateLocationStrings(locale: viewModel.strings.locale)) { location in
                        await viewModel.add(location: location)
                    }
                }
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
            List {
                if !viewModel.myPlaceRows.isEmpty {
                    Section(viewModel.strings.placesSectionMine) {
                        ForEach(viewModel.myPlaceRows) { row in
                            locationButton(for: row)
                        }
                        .onDelete { offsets in
                            Task { await viewModel.deleteMyPlaces(at: offsets) }
                        }
                    }
                }
                Section(viewModel.strings.placesSectionSuggested) {
                    ForEach(viewModel.suggestedRows) { row in
                        locationButton(for: row)
                    }
                }
            }
        }
    }

    private func locationButton(for row: LocationRowView.ViewData) -> some View {
        Button {
            Task { await viewModel.launch(id: row.id) }
        } label: {
            LocationRowView(viewData: row)
        }
        .tint(.primary)
    }
}

#Preview("Locations") {
    PlacesView(repository: PreviewLocationsRepository(locations: .preview), launcher: PreviewLocationLauncher())
}

#Preview("My places") {
    PlacesView(
        repository: PreviewLocationsRepository(
            locations: .preview + [
                Location(name: "Home", longitude: 4.89, latitude: 52.37, createDate: Date(), userCreated: true)
            ]
        ),
        launcher: PreviewLocationLauncher()
    )
}

#Preview("Offline") {
    PlacesView(repository: PreviewLocationsRepository(error: PlacesError.offline), launcher: PreviewLocationLauncher())
}

#Preview("Dutch") {
    PlacesView(
        repository: PreviewLocationsRepository(locations: .preview),
        launcher: PreviewLocationLauncher(),
        strings: PlacesStrings(locale: Locale(identifier: "nl_NL"))
    )
}
