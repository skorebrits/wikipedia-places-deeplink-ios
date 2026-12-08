// swift-tools-version: 6.4

import PackageDescription

let swiftSettings: [SwiftSetting] = [
    .enableUpcomingFeature("ApproachableConcurrency"),
    .treatAllWarnings(as: .error),
]

let swiftLintPlugins: [Target.PluginUsage] = [
    .plugin(name: "SwiftLintBuildToolPlugin", package: "SwiftLintPlugins"),
]

let package = Package(
    name: "PlacesKit",
    defaultLocalization: "en",
    platforms: [
        .iOS("27.0"),
        .macOS("27.0"),
    ],
    products: [
        .library(name: "PlacesDomain", targets: ["PlacesDomain"]),
        .library(name: "PlacesData", targets: ["PlacesData"]),
        .library(name: "PlacesPresentation", targets: ["PlacesPresentation"]),
    ],
    dependencies: [
        .package(path: "../Networking"),
        .package(url: "https://github.com/SimplyDanny/SwiftLintPlugins", from: "0.65.1"),
        .package(url: "https://github.com/nalexn/ViewInspector", from: "0.10.5"),
    ],
    targets: [
        // Entities, repository protocols and domain errors. Depends on nothing.
        .target(
            name: "PlacesDomain",
            swiftSettings: swiftSettings,
            plugins: swiftLintPlugins
        ),
        // Implements the domain protocols: JSON models, mapping and Networking.
        .target(
            name: "PlacesData",
            dependencies: [
                "PlacesDomain",
                .product(name: "Networking", package: "Networking"),
            ],
            swiftSettings: swiftSettings,
            plugins: swiftLintPlugins
        ),
        // View models (and views). Only knows the domain; runs on the main actor by default.
        .target(
            name: "PlacesPresentation",
            dependencies: ["PlacesDomain"],
            resources: [.process("Resources")],
            swiftSettings: swiftSettings + [.defaultIsolation(MainActor.self)],
            plugins: swiftLintPlugins
        ),
        .testTarget(
            name: "PlacesDomainTests",
            dependencies: ["PlacesDomain"],
            swiftSettings: swiftSettings,
            plugins: swiftLintPlugins
        ),
        .testTarget(
            name: "PlacesDataTests",
            dependencies: [
                "PlacesData",
                "PlacesDomain",
                .product(name: "Networking", package: "Networking"),
            ],
            swiftSettings: swiftSettings,
            plugins: swiftLintPlugins
        ),
        .testTarget(
            name: "PlacesPresentationTests",
            dependencies: [
                "PlacesPresentation",
                "PlacesDomain",
                .product(name: "ViewInspector", package: "ViewInspector"),
            ],
            swiftSettings: swiftSettings + [.defaultIsolation(MainActor.self)],
            plugins: swiftLintPlugins
        ),
    ]
)
