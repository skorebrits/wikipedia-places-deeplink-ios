//
//  PlacesState.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

enum PlacesState: Equatable {
    case loading
    case error(ErrorView.ViewData)
    case listLocations
}
