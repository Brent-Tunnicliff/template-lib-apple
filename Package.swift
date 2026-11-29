// swift-tools-version: 6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.
// Copyright © 2026 Brent Tunnicliff <brent@tunnicliff.dev>

import PackageDescription

// MARK: - Package

let package = Package(
    name: "REPLACE_ME",
    platforms: [
        .iOS(.v26),
        .macOS(.v26),
        .tvOS(.v26),
        .watchOS(.v26),
        .visionOS(.v26),
    ],
    products: [
        .library(
            name: "REPLACE_ME",
            targets: ["REPLACE_ME"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/Brent-Tunnicliff/swift-format-plugin", .upToNextMajor(from: "2.0.0")),
        .package(url: "https://github.com/swiftlang/swift-docc-plugin", from: "1.0.0"),
    ],
    targets: [
        .target(name: "REPLACE_ME"),
        .testTarget(
            name: "REPLACE_METests",
            dependencies: ["REPLACE_ME"]
        ),
    ]
)

// MARK: - Common target settings

// Sets values that are common for every target.
// Plugins cannot contain plugins or swift settings.
for target in package.targets where target.type != .plugin {
    // MARK: Plugins

    let commonPlugins: [PackageDescription.Target.PluginUsage] = [
        .plugin(name: "LintBuildPlugin", package: "swift-format-plugin")
    ]

    target.plugins = (target.plugins ?? []) + commonPlugins

    // MARK: Swift compliler settings

    let commonSwiftSettings: [PackageDescription.SwiftSetting] = [
        // Optional: Set defaultIsolation to `MainActor` if desired.
        // Probably only useful in a UI heavy package.
        // .defaultIsolation(MainActor.self),

        // <https://docs.swift.org/latest/documentation/diagnostics/strict-memory-safety/>
        .strictMemorySafety(),

        // Upcoming swift features.
        // To see the list:
        //  - Run `xcrun swiftc -print-supported-features` to see the list of them.
        //  - Or visit <https://www.swift.org/swift-evolution/#?upcoming=true>
        // Details of each can be found at <https://github.com/swiftlang/swift-evolution>.

        // <https://github.com/swiftlang/swift-evolution/blob/main/proposals/0335-existential-any.md>
        .enableUpcomingFeature("ExistentialAny"),

        // <https://github.com/swiftlang/swift-evolution/blob/main/proposals/0409-access-level-on-imports.md>
        .enableUpcomingFeature("InternalImportsByDefault"),

        // <https://github.com/swiftlang/swift-evolution/blob/main/proposals/0444-member-import-visibility.md>
        .enableUpcomingFeature("MemberImportVisibility"),

        // <https://github.com/swiftlang/swift-evolution/blob/main/proposals/0470-isolated-conformances.md>
        .enableUpcomingFeature("InferIsolatedConformances"),

        // <https://github.com/swiftlang/swift-evolution/blob/main/proposals/0461-async-function-isolation.md>
        .enableUpcomingFeature("NonisolatedNonsendingByDefault"),

        // <https://github.com/swiftlang/swift-evolution/blob/main/proposals/0481-weak-let.md>
        .enableUpcomingFeature("ImmutableWeakCaptures"),
    ]

    target.swiftSettings = (target.swiftSettings ?? []) + commonSwiftSettings
}
