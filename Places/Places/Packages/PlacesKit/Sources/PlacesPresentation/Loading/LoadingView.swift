//
//  LoadingView.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import SwiftUI

struct LoadingView: View {

    struct ViewData: Equatable {
        let message: String
    }

    let viewData: ViewData

    var body: some View {
        ProgressView(viewData.message)
            .task {
                do {
                    try await Task.sleep(for: .seconds(1))
                    AccessibilityNotification.Announcement(viewData.message).post()
                } catch {
                    return
                }
            }
    }
}

#Preview {
    LoadingView(viewData: .init(message: PlacesStrings().placesLoading))
}
