//
//  ErrorView.swift
//  PlacesKit
//
//  Created by Sander Korebrits on 08/12/2026.
//

import SwiftUI

struct ErrorView: View {

    struct ViewData: Equatable {
        let title: String
        let message: String
        let retry: String
    }

    let viewData: ViewData
    let retry: () -> Void

    var body: some View {
        ContentUnavailableView {
            Label(viewData.title, systemImage: "exclamationmark.triangle")
        } description: {
            Text(viewData.message)
        } actions: {
            Button(viewData.retry, action: retry)
        }
    }
}

#Preview {
    let strings = PlacesStrings()
    ErrorView(
        viewData: .init(
            title: strings.errorTitleOffline,
            message: strings.errorMessageOffline,
            retry: strings.errorRetry
        )
    ) { }
}
