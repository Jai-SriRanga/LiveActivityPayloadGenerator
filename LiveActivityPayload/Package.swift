// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "LiveActivityPayload",
    platforms: [
        .iOS(.v15),
        .macOS(.v12)
    ],
    products: [
        .library(
            name: "LiveActivityPayload",
            targets: ["LiveActivityPayload"]
        ),
    ],
    targets: [
        .target(
            name: "LiveActivityPayload",
            dependencies: []
        )
    ]
)
