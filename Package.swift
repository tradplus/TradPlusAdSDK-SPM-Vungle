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
            .exact("15.15.0")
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
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Vungle/releases/download/15.15.0/TPVungleAdapter-15.15.0.xcframework.zip",
            checksum: "310cd48b8549814403f3c4ed3bb652988a4fafabfb30fdf0ab59a9f35d0291c7"
        ),
    ]
)
