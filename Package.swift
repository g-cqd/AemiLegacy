// swift-tools-version: 6.3

import CompilerPluginSupport
import PackageDescription

let appSettings: [SwiftSetting] = [
    .enableUpcomingFeature("ExistentialAny"),
    .enableUpcomingFeature("NonisolatedNonsendingByDefault")
]

let package = Package(
    name: "AemiLegacy",
    platforms: [
        .iOS(.v18), .macOS(.v15), .tvOS(.v18), .watchOS(.v11), .visionOS(.v2), .macCatalyst(.v18)
    ],
    products: [
        .library(name: "AemiLegacy", targets: ["AemiLegacy"]),
        .library(name: "Aemi", targets: ["AemiLegacy"]),
        .library(name: "AemiCore", targets: ["AemiCore"]),
        .library(name: "AemiUI", targets: ["AemiUI"]),
        .library(name: "AemiTesting", targets: ["AemiTesting"]),
        .library(name: "Loggable", targets: ["Loggable"])
    ],
    dependencies: [
        .package(url: "https://github.com/swiftlang/swift-syntax.git", "603.0.0" ..< "605.0.0"),
        .package(url: "https://github.com/apple/swift-log.git", from: "1.16.2"),
        .package(
            url: "https://github.com/g-cqd/Obfuscation.git",
            from: "0.1.2"
        ),
        .package(
            url: "https://github.com/g-cqd/Aemi.git",
            from: "0.1.12"
        )
    ],
    targets: [
        .macro(
            name: "AemiLegacyMacros",
            dependencies: [
                .product(name: "AemiMacroSupport", package: "Aemi"),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftDiagnostics", package: "swift-syntax"),
                .product(name: "SwiftParser", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax")
            ]
        ),
        .target(
            name: "AemiLegacy",
            dependencies: [
                "AemiCore",
                "AemiUI",
                "Loggable",
                .product(name: "InternedStrings", package: "Obfuscation")
            ],
            path: "Sources/Aemi",
            swiftSettings: appSettings
        ),
        .target(name: "AemiCore", swiftSettings: appSettings),
        .target(name: "AemiUI", dependencies: ["AemiCore"], swiftSettings: appSettings),
        .target(name: "AemiTesting", dependencies: ["AemiCore"], swiftSettings: appSettings),
        .target(
            name: "Loggable",
            dependencies: [
                "AemiLegacyMacros",
                .product(name: "Logging", package: "swift-log", condition: .when(platforms: [.linux]))
            ],
            swiftSettings: appSettings
        ),
        .testTarget(
            name: "AemiCoreTests",
            dependencies: ["AemiCore", .product(name: "AemiTestKit", package: "Aemi")],
            swiftSettings: appSettings
        ),
        .testTarget(
            name: "AemiTestingTests",
            dependencies: ["AemiCore", "AemiTesting", .product(name: "AemiTestKit", package: "Aemi")],
            swiftSettings: appSettings
        ),
        .testTarget(
            name: "LoggableTests",
            dependencies: [
                "Loggable",
                "AemiLegacyMacros",
                .product(name: "SwiftSyntaxMacrosTestSupport", package: "swift-syntax")
            ],
            swiftSettings: appSettings
        )
    ],
    swiftLanguageModes: [.v6]
)
