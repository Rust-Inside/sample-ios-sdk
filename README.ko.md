# Swift / iOS SDK

[English](README.md)

SDK의 `canReport`는 피드에서 받은 사용자·작성자 ID로 Rust 규칙을 실행합니다. `report`는 서버에 신고를 보내고 접수증을 반환합니다.

## 설치

Xcode에서 아래 패키지를 정확한 버전 `0.4.0`으로 추가하고 앱 타깃에 `SampleRustCoreSDK`를 연결하세요. Swift 6, iOS 18 이상 또는 macOS 14 이상을 지원합니다.

```text
https://github.com/Rust-Inside/sample-ios-sdk.git
```

## 신고하기

```swift
import SampleRustCoreSDK

let client = RpcClient(baseURL: origin, authorization: "Bearer \(token)")
if try client.canReport(viewerID, post.author_id) {
    let receipt = try await client.report(post.id, .spam)
}
```

## 예제 실행

실행 중인 서버와 같은 `SAMPLE_API_TOKEN`을 설정하세요. 기본 주소는 `http://127.0.0.1:8080`이며 `SAMPLE_API_ORIGIN`으로 바꿀 수 있습니다.

```sh
swift run --package-path example ReportExample
```

[예제 코드](https://github.com/Rust-Inside/sample-ios-sdk/blob/main/example/Sources/ReportExample/main.swift) · [GitHub Release](https://github.com/Rust-Inside/sample-ios-sdk/releases/tag/v0.4.0) · [서버 실행](https://github.com/Rust-Inside/sample-server-sdk)
