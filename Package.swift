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
            url: "https://public.releases.juspay.in/release/ios/hyper-sdk/2.2.10.3/HyperAPay.zip",
            checksum: "fd39c197da505062b623320f7e6f683d7e616bef7e0778d6b272286085959ec0"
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
