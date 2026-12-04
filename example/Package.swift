// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "ReportExample", platforms: [.macOS(.v14), .iOS(.v18)],
    dependencies: [.package(url: "https://github.com/Rust-Inside/sample-ios-sdk.git", exact: "0.3.0")],
    targets: [.executableTarget(
        name: "ReportExample",
        dependencies: [.product(name: "SampleRustCoreSDK", package: "sample-ios-sdk")]
    )]
)
