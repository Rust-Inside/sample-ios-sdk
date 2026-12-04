// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "SampleRustCoreSDK",
    platforms: [.iOS(.v18), .macOS(.v14)],
    products: [.library(name: "SampleRustCoreSDK", targets: ["SampleRustCoreSDK"])],
    dependencies: [
        .package(url: "https://github.com/swiftwasm/WasmKit.git", exact: "0.2.2"),
        .package(url: "https://github.com/apple/swift-system", "1.5.0"..<"1.7.0"),
    ],
    targets: [.target(name: "SampleRustCoreSDK", dependencies: [.product(name: "WasmKit", package: "WasmKit"), .product(name: "SystemPackage", package: "swift-system")])]
)
