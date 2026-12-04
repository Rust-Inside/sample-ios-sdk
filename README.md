# Swift / iOS SDK

[한국어](README.ko.md)

Call the Rust API from Swift 6 on iOS 18+ or macOS 14+.

## Installation

In Xcode, open File → Add Package Dependencies. Add this URL at exact version `0.3.0` and link `SampleRustCoreSDK` to your target.

```text
https://github.com/Rust-Inside/sample-ios-sdk.git
```

## Shared report rule

Swift links the Rust rule as an XCFramework for macOS and arm64 iOS devices and simulators. Both the app and the server use that function to reject self-reports.

```swift
import ReportPolicy

if report_can_report(feed.viewer_id, post.author_id) {
    let receipt = try await client.report(post.id, .spam)
}
```

On iPhone, use a server address reachable from the device.

## Run the example

Clone [sample-rust-core](https://github.com/Rust-Inside/sample-rust-core) next to this repository and run its main branch. Use Xcode and rustup. Set the same `SAMPLE_API_TOKEN` in the example shell. `SAMPLE_API_ORIGIN` defaults to `http://127.0.0.1:8080`.

```sh
bash ../sample-rust-core/scripts/build-policy.sh apple example/vendor
swift run --package-path example ReportExample
```

[Example source](https://github.com/Rust-Inside/sample-ios-sdk/blob/main/example/Sources/ReportExample/main.swift) · [v0.3.0 release](https://github.com/Rust-Inside/sample-ios-sdk/releases/tag/v0.3.0) · [MIT](LICENSE)
