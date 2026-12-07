# wikipedia-places-deeplink-ios
Adds deep linking to a location in the Wikipedia iOS app. Includes an iOS app that demonstrates the feature.

## Wikipedia source version
The `Wikipedia` folder is based on a clone of [wikimedia/wikipedia-ios](https://github.com/wikimedia/wikipedia-ios):

- Commit: [`18391d6f582499b03f02a24f64f360bb408ced41`](https://github.com/wikimedia/wikipedia-ios/commit/18391d6f582499b03f02a24f64f360bb408ced41) (2 December 2026)
- Tags: `releases/2026.12.02`, `betas/6219`

## Places project configuration
The `Places` app is created with Xcode 27.2 and targets iOS 27.2 (iPhone and iPad).

Swift concurrency build settings:

| Setting | Value | Effect |
|---|---|---|
| `SWIFT_VERSION` | `6.0` | Swift 6 language mode: data-race safety problems are compile errors |
| `SWIFT_DEFAULT_ACTOR_ISOLATION` | `MainActor` | Code runs on the main actor unless marked otherwise |
| `SWIFT_APPROACHABLE_CONCURRENCY` | `YES` | Enables the Swift 6.2 "approachable concurrency" features |
| `SWIFT_TREAT_WARNINGS_AS_ERRORS` | `YES` | Any remaining compiler warning fails the build |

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
- Networking, Reachability, Model, Domain and Presentation are packaged to separate concerns.

### Accessibility 
From https://www.abnamro.nl/nl/prive/abnamro/toegankelijkheid/informatie-onze-toegankelijkheid.html the app has:

- Correct labels for VoiceOver
- Dynamic type 
- Error Messages 
- Valid ranges for input
- Status messages for loading & errors