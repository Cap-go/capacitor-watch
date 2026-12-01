// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorWatch",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorWatch",
            targets: ["CapgoWatchPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "CapgoWatchPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/CapgoWatchPlugin"),
        .testTarget(
            name: "CapgoWatchPluginTests",
            dependencies: ["CapgoWatchPlugin"],
            path: "ios/Tests/CapgoWatchPluginTests")
    ]
)
