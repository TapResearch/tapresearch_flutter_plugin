// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "tapresearch_flutter_plugin",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "tapresearch-flutter-plugin", targets: ["tapresearch_flutter_plugin"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(url: "https://github.com/TapResearch/TapResearch-iOS-SDK.git", exact: "3.7.7--xc26")
    ],
    targets: [
        .target(
            name: "tapresearch_flutter_plugin",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "TapResearchSDK", package: "TapResearch-iOS-SDK")
            ],
            resources: [.process("PrivacyInfo.xcprivacy")]
        )
    ]
)
