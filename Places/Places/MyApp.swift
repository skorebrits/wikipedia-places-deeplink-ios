import PlacesData
import PlacesPresentation
import SwiftUI

@main
struct MyApp: App {

    private let repository = DefaultLocationsRepository(url: AppConfiguration.locationsURL)

    var body: some Scene {
        WindowGroup {
            PlacesView(repository: repository, launcher: WikipediaLocationLauncher())
        }
    }
}
