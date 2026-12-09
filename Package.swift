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
            .exact("15.19.0")
        ),
        .package(
            url: "https://github.com/Vungle/VungleAdsSDK-SwiftPackageManager.git",
            .exact("7.8.0")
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
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Vungle/releases/download/15.19.0/TPVungleAdapter-15.19.0.xcframework.zip",
            checksum: "5181f963b65520a071c344e2490bb65070838fca7467e0e26fba2b720a5b2431"
        ),
    ]
)
