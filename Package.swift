// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "About",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
    ],
    products: [
        .library(
            name: "About",
            targets: ["About"]
        ),
    ],
    targets: [
        .target(
            name: "About",
            path: "Sources/About"
        ),
    ]
)
