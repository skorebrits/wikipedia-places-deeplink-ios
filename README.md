# wikipedia-places-deeplink-ios
Adds deep linking to a location in the Wikipedia iOS app. Includes an iOS app that demonstrates the feature.

https://github.com/user-attachments/assets/d5b829c0-bf2a-4401-8a5c-6f30a7cb5dec

## Wikipedia source version
The `Wikipedia` folder is based on a clone of [wikimedia/wikipedia-ios](https://github.com/wikimedia/wikipedia-ios):

- Commit: [`18391d6f582499b03f02a24f64f360bb408ced41`](https://github.com/wikimedia/wikipedia-ios/commit/18391d6f582499b03f02a24f64f360bb408ced41) (2 December 2026)
- Tags: `releases/2026.12.02`, `betas/6219`

## Places project configuration
The `Places` app is created with Xcode 27.2 and targets iOS 27.0 (iPhone and iPad).

> **Requires Xcode 27 or later.** The project uses the new JSON-based Xcode project format (`Places.xcodeproj/project.xcproj`), which earlier Xcode versions can't open. The Swift packages also use `swift-tools-version: 6.4`.

Swift concurrency build settings:

| Setting | Value | Effect |
|---|---|---|
| `SWIFT_VERSION` | `6.0` | Swift 6 language mode: data-race safety problems are compile errors |
| `SWIFT_DEFAULT_ACTOR_ISOLATION` | `MainActor` | Code runs on the main actor unless marked otherwise |
| `SWIFT_APPROACHABLE_CONCURRENCY` | `YES` | Enables the Swift 6.2 "approachable concurrency" features |
| `SWIFT_TREAT_WARNINGS_AS_ERRORS` | `YES` | Any remaining compiler warning fails the build |

## Places structure
The app target is kept thin. All code lives in local Swift packages, so each layer can only use what its package depends on.

```
Places/
├── Config/                        xcconfig files and Info.plist (locations URL, Wikipedia URL scheme)
└── Places/
    ├── MyApp.swift                Creates the repository and launcher and shows PlacesView
    └── Packages/
        ├── Networking/            Generic HTTP: fetching data, validating responses, networking errors
        └── PlacesKit/
            ├── PlacesDomain       Models, repository and launcher protocols, errors. No dependencies
            ├── PlacesData         Repository, JSON decoding, mapping, opening the Wikipedia app
            └── PlacesPresentation SwiftUI views, ViewModels, localized strings
```

| Package | Depends on | Responsibility |
|---|---|---|
| `Networking` | — | Reusable networking that knows nothing about places |
| `PlacesDomain` | — | The language of the app: `Location`, `LocationsRepository`, `LocationLauncher`, `PlacesError` |
| `PlacesData` | `PlacesDomain`, `Networking` | Implements the domain protocols: fetches and maps the locations, opens `wikipedia://places?lat=…&lon=…` |
| `PlacesPresentation` | `PlacesDomain` | The screens. Only knows the domain protocols, not how data is fetched |

The app target is the only place where `PlacesData` and `PlacesPresentation` meet: it injects the implementations into `PlacesView`.

### App icon
The app icon (`AppIcon.icon`) was created using Claude. It has light, dark and tinted variants.

### Concurrency
- `PlacesPresentation` and the app run on the main actor by default.
- `PlacesDomain`, `PlacesData` and `Networking` are nonisolated, so networking, decoding and mapping don't run on the main thread.
- `DefaultLocationsRepository` is an `actor`, so its locations are safe to read and change from any thread.

### MVVM
Every screen follows the same pattern:

- **View:** a SwiftUI view that owns its `@Observable` ViewModel with `@State`. It only shows what it gets and forwards user actions.
- **ViewModel:** holds the state and logic: loading, errors, validation, deleting. It turns domain models into `ViewData`.
- **ViewData:** a plain struct per subview with the exact texts to show, such as `LocationRowView.ViewData` or `InputFieldView.ViewData`.
- **Strings:** one struct per screen (`PlacesStrings`, `CreateLocationStrings`) with all translations from the String Catalog. The ViewModel chooses which text to use.

`PlacesViewModel` is the only ViewModel that talks to the repository. `CreateLocationView` returns the new location through an `onSave` closure, so it doesn't know where locations are stored.

### Accessibility
VoiceOver is part of the design, not an afterthought:

- Rows, input fields and buttons have labels and hints. A row is read as one element: name and coordinates.
- Screen changes, a loading state that takes longer than a second, and input errors are announced.
- Input fields show the valid range and an error with an example, both on screen and for VoiceOver.
- Deleting your own places is available as a VoiceOver action on the row.
- All texts are available in English and Dutch.

VoiceOver is also used for testing. Because labels, hints and error texts are part of the `ViewData`, unit tests check what VoiceOver reads, not just what is shown on screen. The app is also checked manually with VoiceOver and Dynamic Type in the Simulator.

### Tests
Tests use Swift Testing, and [ViewInspector](https://github.com/nalexn/ViewInspector) for the SwiftUI views. Test folders mirror the source folders of each package.

| Package | Tests | Line coverage |
|---|---|---|
| `Networking` | 17 | 100% |
| `PlacesDomain` | covered by the Data and Presentation tests (no separate test target) | 100% |
| `PlacesData` | 25 | 100% |
| `PlacesPresentation` | 59 | 90% |

`PreviewLocationsRepository` and `PreviewLocationLauncher` live in `PlacesPresentation` on purpose: the same internal helpers power the SwiftUI previews and the Presentation tests (through `@testable import`), so they are not duplicated. Being internal, they are not visible to the app.

The remaining lines in `PlacesPresentation` are SwiftUI closures that ViewInspector can't trigger, such as VoiceOver announcements, the sheet and the swipe-to-delete action. These are tested manually in the Simulator.

Run all tests from the `Places` folder:

```
xcodebuild -project Places.xcodeproj -scheme Places -destination 'platform=iOS Simulator,name=iPhone 17 Pro,OS=27.0' -skipPackagePluginValidation test
```

# Plan

## Wikipedia
The Wikipedia app is modified so it directly switches to the places tab when it's deeplinked with a coordinate scheme. 

### Features
- The deeplink format is: `wikipedia://places?lat=52.37&lon=4.89`
- The deeplink is validated 
- The deeplink is converted to a coordinate
- The places tab is opened and displays results for that coordinate

## Places 
Locations are fetched from a URL and displayed in a list. When tapping an item the modified Wikipedia app is opened. Users can add custom locations to this list. 

### Features
- The app is built using Swift 6 for Swift Concurrency
- The app uses MVVM as architecture
- Networking, Model, Domain and Presentation are packaged to separate concerns.

### Accessibility 
From https://www.abnamro.nl/nl/prive/abnamro/toegankelijkheid/informatie-onze-toegankelijkheid.html the app has:

- Correct labels for VoiceOver
- Dynamic type 
- Error Messages 
- Valid ranges for input
- Status messages for loading & errors