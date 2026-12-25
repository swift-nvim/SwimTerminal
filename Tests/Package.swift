// swift-tools-version: 6.3

import PackageDescription

let package = Package(
    name: "SwimTerminalTests",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .executable(
            name: "swimtermregression",
            targets: ["SwimTerminalRegressionTests"]
        ),

        .executable(
            name: "swimtermtest",
            targets: ["SwimTerminalTestFlows"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/swift-tooling/TestFlows.git", branch: "master"),
        .package(
            url: "https://github.com/swift-nvim/Swim.git",
            branch: "master"
        ),
        .package(
            url: "https://github.com/swift-nvim/SwimInterpreter.git",
            branch: "master"
        ),
        .package(
            url: "https://github.com/swift-lco/Terminal.git",
            branch: "master"
        ),
        .package(
            url: "https://github.com/swift-lco/Surface.git",
            branch: "master"
        ),
        .package(path: ".."),
    ],
    targets: [
        .executableTarget(
            name: "SwimTerminalRegressionTests",
            dependencies: [.product(name: "SwimTerminal", package: "SwimTerminal"), "Terminal", .product(name: "Surface", package: "Surface"), .product(name: "TestFlows", package: "TestFlows")]
        ),
        .executableTarget(
            name: "SwimTerminalTestFlows",
            dependencies: [
                .product(name: "SwimTerminal", package: "SwimTerminal"),
                "Swim",
                "SwimInterpreter",
                "Terminal",
                .product(name: "Surface", package: "Surface"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)
