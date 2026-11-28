// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "AlertKit",
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
        .visionOS(.v1)
    ],
    products: [
        .library(name: "AlertKit", targets: ["AlertKit"])
    ],
    targets: [
        .target(name: "AlertKit")
    ],
    swiftLanguageModes: [.v5]
)
