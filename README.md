# Swift / iOS SDK

[한국어](README.ko.md)

Use `canReport` to check the viewer and author IDs from the feed locally. Call `report` to submit the report and receive a receipt. The server checks the same Rust rule against its database.

## Install

In Xcode, add this package at exact version `0.4.0` and link `SampleRustCoreSDK`. Requires Swift 6, iOS 18+ or macOS 14+.

```text
https://github.com/Rust-Inside/sample-ios-sdk.git
```

## Report a post

```swift
import SampleRustCoreSDK

let client = RpcClient(baseURL: origin, authorization: "Bearer \(token)")
if try client.canReport(viewerID, post.author_id) {
    let receipt = try await client.report(post.id, .spam)
}
```

## Run the example

Set `SAMPLE_API_TOKEN` to the running server’s token. The example uses `http://127.0.0.1:8080` by default. Set `SAMPLE_API_ORIGIN` to use another server.

```sh
swift run --package-path example ReportExample
```

The attachment example uses the upload endpoints on the server’s main branch. Set `SAMPLE_ATTACHMENT` to an absolute file path for the CLI to check the server policy and attach the file after reporting.

[Example](https://github.com/Rust-Inside/sample-ios-sdk/blob/main/example/Sources/ReportExample/main.swift) · [GitHub Release](https://github.com/Rust-Inside/sample-ios-sdk/releases/tag/v0.4.0) · [Run the server](https://github.com/Rust-Inside/sample-server-sdk)
