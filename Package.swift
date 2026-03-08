// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "Finnear",
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
        .tvOS(.v15),
        .watchOS(.v8),
    ],
    products: [
        .library(name: "Finnear", targets: ["Finnear"]),
    ],
    targets: [
        .target(name: "Finnear"),
        .testTarget(name: "FinnearTests", dependencies: ["Finnear"]),
    ]
)
