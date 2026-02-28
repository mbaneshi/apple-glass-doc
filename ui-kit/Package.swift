// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "AppleGlass",
    platforms: [
        .iOS(.v18),
        .macOS(.v15),
    ],
    products: [
        .library(name: "AppleGlass", targets: ["AppleGlass"]),
    ],
    targets: [
        .target(
            name: "AppleGlass",
            dependencies: [],
            path: "Sources/AppleGlass",
            exclude: []
        ),
    ]
)
