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
            .exact("15.13.0")
        ),
        .package(
            url: "https://github.com/Vungle/VungleAdsSDK-SwiftPackageManager.git",
            .exact("7.7.6")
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
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Vungle/releases/download/15.13.0/TPVungleAdapter-15.13.0.xcframework.zip",
            checksum: "27d6a4d230a44b77924cecdb53cba833a2d7ed716c145d38b47ec6733b1fdf2d"
        ),
    ]
)
