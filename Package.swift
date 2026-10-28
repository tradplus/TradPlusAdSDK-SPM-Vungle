// swift-tools-version:5.3

import PackageDescription

let package = Package(
    name: "TradPlusVungleAdapter",
    platforms: [
        .iOS(.v12),
    ],
    products: [
        .library(
            name: "TradPlusVungleAdapter",
            targets: ["TradPlusVungleAdapter"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM.git",
            .exact("15.17.0")
        ),
        .package(
            url: "https://github.com/Vungle/VungleAdsSDK-SwiftPackageManager.git",
            .exact("7.7.7")
        ),
    ],
    targets: [
        .target(
            name: "TradPlusVungleAdapter",
            dependencies: [
                .target(name: "TPVungleAdapter"),
                .product(name: "TradPlusAdSDK", package: "TradPlusAdSDK-SPM"),
                .product(name: "VungleAdsSDK", package: "VungleAdsSDK-SwiftPackageManager"),
            ],
            path: ".",
            sources: ["Sources/TradPlusVungleAdapter/TradPlusVungleAdapter.swift"]
        ),
        .binaryTarget(
            name: "TPVungleAdapter",
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Vungle/releases/download/15.17.0/TPVungleAdapter-15.17.0.xcframework.zip",
            checksum: "fe8844c9afbf45ea439821511f9c5a6fc11c08d5b8222d37e323a99aa87c83c8"
        ),
    ]
)
