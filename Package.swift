// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "SpanMemory",
    platforms: [
        .iOS(.v17),
        .macOS(.v14)
    ],
    products: [
        .library(
            name: "SpanMemory",
            targets: ["SpanMemory"]
        )
    ],
    targets: [
        .target(
            name: "SpanMemory",
            dependencies: [],
            path: "Sources/SpanMemory"
        ),
        .testTarget(
            name: "SpanMemoryTests",
            dependencies: ["SpanMemory"],
            path: "Tests/SpanMemoryTests"
        )
    ]
)
