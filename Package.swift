// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "label",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "Label",
            targets: ["Label"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/slug", branch: "main")
    ],
    targets: [
        .target(
            name: "Label",
            dependencies: [
                .product(name: "Slug", package: "slug")
            ]
        ),
        .testTarget(
            name: "Label Tests",
            dependencies: [
                .target(name: "Label"),
                .product(name: "Slug", package: "slug"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
