# Swift / iOS SDK · v0.3.0

[한국어](README.ko.md)

Use this HTTP client to read the signed-in profile and submit a post report. The Rust server saves the report in SQLite and returns a receipt.

## Installation

Add the repository below in Xcode under **File → Add Package Dependencies**, choose exact version `0.3.0` and link `SampleRustCoreSDK` to the app target. The source package uses Swift 6, iOS 18+ or macOS 14+.

```text
https://github.com/Rust-Inside/sample-ios-sdk.git
```

## Read a profile and report a post

```swift
import SampleRustCoreSDK

let api = RpcClient(baseURL: origin, authorization: "Bearer \(token)")
let profile = try await api.getMe()
let receipt = try await api.report("post-42", .spam)
```

On an iPhone, use a service URL reachable from the device.

## Run the example

Start the [Rust server](https://github.com/Rust-Inside/sample-rust-core), set the same `SAMPLE_API_TOKEN` in the example shell, and run from the default branch of this repository. `SAMPLE_API_ORIGIN` defaults to `http://127.0.0.1:8080`.

```sh
swift run --package-path example ReportExample
```

[Example source](https://github.com/Rust-Inside/sample-ios-sdk/blob/main/example/Sources/ReportExample/main.swift) · [v0.3.0 release](https://github.com/Rust-Inside/sample-ios-sdk/releases/tag/v0.3.0) · [MIT](LICENSE)
