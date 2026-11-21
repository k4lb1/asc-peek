// swift-tools-version: 6.2
import PackageDescription

/// asc-peek reads and changes App Store Connect data with a configured API key.
/// The API client, ASCKit, comes from App Sales Overview.
let package = Package(
    name: "asc-peek",
    platforms: [.macOS(.v15)],
    dependencies: [
        .package(url: "https://github.com/k4lb1/app-sales-overview.git", branch: "main"),
    ],
    targets: [
        .executableTarget(name: "asc-peek", dependencies: [.product(name: "ASCKit", package: "app-sales-overview")]),
    ]
)
