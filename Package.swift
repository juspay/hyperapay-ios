// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "HyperAPay",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "HyperAPay",
            targets: ["HyperAPayWrapper"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/amzn/amazon-pay-hardened-sdk-ios",
            exact: "1.0.0"
        ),
    ],
    targets: [
        .binaryTarget(
            name: "HyperAPay",
            url: "https://public.releases.juspay.in/release/ios/hyper-sdk/2.2.10.2/HyperAPay.zip",
            checksum: "815467479de8a10a337bbc4913f795a0cd3c517792582f6bae18e640dc6fef4c"
        ),
        // Binary targets cannot declare dependencies, so this thin source
        // target links HyperAPay together with the Amazon Pay package.
        .target(
            name: "HyperAPayWrapper",
            dependencies: [
                "HyperAPay",
                .product(name: "AmazonPayHardenediOSSDK", package: "amazon-pay-hardened-sdk-ios"),
            ],
            path: "Sources/HyperAPayWrapper"
        ),
    ]
)
