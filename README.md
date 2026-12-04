# Swift / iOS SDK

[한국어](README.ko.md)

Use `canReport` to check the viewer and author IDs from the feed locally. Call `report` to submit the report and receive a receipt. The server checks the same Rust rule against its database.

## Install

In Xcode, add this package at exact version `0.5.0` and link `SampleRustCoreSDK`. Requires Swift 6, iOS 18+ or macOS 14+.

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

## Attach a photo or video

Use `client.uploadPolicy()` to populate the picker. Pass the report ID and selected file (`URL`) to the same client. The SDK checks the latest policy and returns an `attachmentId` after uploading.

```swift
let attachment = try await client.uploadAttachment(receipt.reportId, file: fileURL)
```

## Run the example

Set `SAMPLE_API_TOKEN` to the running server’s token. The example uses `http://127.0.0.1:8080` by default. Set `SAMPLE_API_ORIGIN` to use another server.

```sh
swift run --package-path example ReportExample
```

To attach a file from the CLI, set `SAMPLE_ATTACHMENT` to its absolute path before running the example.

[Example](https://github.com/Rust-Inside/sample-ios-sdk/blob/main/example/Sources/ReportExample/main.swift) · [GitHub Release](https://github.com/Rust-Inside/sample-ios-sdk/releases/tag/v0.5.0) · [Run the server](https://github.com/Rust-Inside/sample-server-sdk)
