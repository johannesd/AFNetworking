// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "AFNetworking",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "AFNetworking", targets: ["AFNetworking"])
    ],
    targets: [
        .target(
            name: "AFNetworking",
            path: ".",
            exclude: ["AFNetworking.podspec", "AFNetworking.xcworkspace", "CHANGELOG.md", "CONTRIBUTING.md", "Example", "LICENSE", "README.md", "Tests"],
            sources: ["AFNetworking", "UIKit+AFNetworking"],
            publicHeadersPath: "include",
            cSettings: [
                .headerSearchPath("include/AFNetworking"),
                // A failed assertion must not crash a released app
                .define("NS_BLOCK_ASSERTIONS", to: "1", .when(configuration: .release))
            ]
        )
    ]
)
