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
        .target(
            name: "PlacesDomain",
            swiftSettings: swiftSettings,
            plugins: swiftLintPlugins
        ),
        .target(
            name: "PlacesData",
            dependencies: [
                "PlacesDomain",
                .product(name: "Networking", package: "Networking"),
            ],
            swiftSettings: swiftSettings,
            plugins: swiftLintPlugins
        ),
        .target(
            name: "PlacesPresentation",
            dependencies: ["PlacesDomain"],
            resources: [.process("Resources")],
            swiftSettings: swiftSettings + [.defaultIsolation(MainActor.self)],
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
