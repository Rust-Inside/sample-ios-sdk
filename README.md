# Swift / iOS SDK · v0.3.0

[한국어](README.ko.md)

Call the Rust API from Swift 6 on iOS 18+ or macOS 14+.

## Installation

In Xcode, open File → Add Package Dependencies. Add this URL at exact version `0.3.0` and link `SampleRustCoreSDK` to your target.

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

The server returns a receipt after it saves the report in SQLite. On an iPhone, use a server URL the device can reach.

## Run the example

Start the [Rust server](https://github.com/Rust-Inside/sample-rust-core). Set the same `SAMPLE_API_TOKEN` in your shell and run the example from main. `SAMPLE_API_ORIGIN` defaults to `http://127.0.0.1:8080`.

```sh
swift run --package-path example ReportExample
```

[Example source](https://github.com/Rust-Inside/sample-ios-sdk/blob/main/example/Sources/ReportExample/main.swift) · [v0.3.0 release](https://github.com/Rust-Inside/sample-ios-sdk/releases/tag/v0.3.0) · [MIT](LICENSE)
