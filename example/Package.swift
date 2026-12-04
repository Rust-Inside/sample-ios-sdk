// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "ReportExample", platforms: [.macOS(.v14), .iOS(.v18)],
    dependencies: [.package(url: "https://github.com/Rust-Inside/sample-ios-sdk.git", exact: "0.3.0")],
    targets: [.binaryTarget(name: "ReportPolicy", path: "vendor/ReportPolicy.xcframework"), .executableTarget(
        name: "ReportExample",
        dependencies: ["ReportPolicy", .product(name: "SampleRustCoreSDK", package: "sample-ios-sdk")]
    )]
)
