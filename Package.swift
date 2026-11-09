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
            .exact("15.18.0")
        ),
        .package(
            url: "https://github.com/Vungle/VungleAdsSDK-SwiftPackageManager.git",
            .exact("7.7.8")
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
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Vungle/releases/download/15.18.0/TPVungleAdapter-15.18.0.xcframework.zip",
            checksum: "e00244366fd8080131595c3db0383468e54c96b5f2109fe3e38894edb154dccb"
        ),
    ]
)
