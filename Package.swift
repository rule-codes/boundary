// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "boundary",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Boundary", targets: ["Boundary"])
    ],
    traits: [
        .trait(name: "Facet", description: "Facet integration"),
        .trait(name: "Orthant", description: "Orthant integration"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/facet", branch: "main"),
        .package(url: "https://github.com/rule-codes/axis", branch: "main"),
        .package(url: "https://github.com/rule-codes/direction", branch: "main"),
        .package(url: "https://github.com/rule-codes/orthant", branch: "main"),
    ],
    targets: [
        .target(
            name: "Boundary",
            dependencies: [
                .product(name: "Facet", package: "facet"),
                .product(name: "Axis", package: "axis"),
                .product(name: "Direction", package: "direction"),
                .product(name: "Orthant", package: "orthant"),
            ],
            path: "Sources/Boundary"
        ),
        .testTarget(
            name: "Boundary Tests",
            dependencies: [
                .target(name: "Boundary"),
                .product(name: "Facet", package: "facet"),
                .product(name: "Axis", package: "axis"),
                .product(name: "Direction", package: "direction"),
                .product(name: "Orthant", package: "orthant"),
            ],
            path: "Tests/Boundary Tests"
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
