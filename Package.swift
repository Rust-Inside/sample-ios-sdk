// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "SampleRustCoreSDK",
    platforms: [.iOS(.v18), .macOS(.v14)],
    products: [.library(name: "SampleRustCoreSDK", targets: ["SampleRustCoreSDK"])],
    targets: [.target(name: "SampleRustCoreSDK")]
)
