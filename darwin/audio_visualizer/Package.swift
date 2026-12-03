// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "audio_visualizer",
    platforms: [.iOS(.v13), .macOS(.v10_15)],
    products: [
        .library(name: "audio-visualizer", targets: ["audio_visualizer"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "audio_visualizer",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                "AudioVisualizerFFT"
            ],
            resources: [.process("PrivacyInfo.xcprivacy")]
        ),
        .target(name: "AudioVisualizerFFT")
    ]
)
