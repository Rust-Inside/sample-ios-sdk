# Swift / iOS SDK

[English](README.md)

Swift 6에서 Rust API를 호출합니다. iOS 18 이상, macOS 14 이상을 지원합니다.

## 설치

Xcode의 File → Add Package Dependencies에서 아래 URL과 정확한 버전 `0.3.0`을 선택하고 앱 타깃에 `SampleRustCoreSDK`를 추가하세요.

```text
https://github.com/Rust-Inside/sample-ios-sdk.git
```

## 앱과 서버의 신고 규칙

Swift는 Rust 규칙을 XCFramework로 연결합니다. macOS와 arm64 iOS 기기·시뮬레이터용입니다. 앱과 서버는 같은 Rust 함수로 본인 글 신고를 막습니다.

```swift
import ReportPolicy

if report_can_report(feed.viewer_id, post.author_id) {
    let receipt = try await client.report(post.id, .spam)
}
```

iPhone에서는 기기가 접속할 수 있는 서버 주소를 쓰세요.

## 실행 예제

이 저장소 옆에 [sample-rust-core](https://github.com/Rust-Inside/sample-rust-core/blob/main/README.ko.md)의 main을 받아 실행하세요. Xcode와 rustup이 필요합니다. 예제 셸에도 서버와 같은 `SAMPLE_API_TOKEN`을 설정합니다. `SAMPLE_API_ORIGIN` 기본값은 `http://127.0.0.1:8080`입니다.

```sh
bash ../sample-rust-core/scripts/build-policy.sh apple example/vendor
swift run --package-path example ReportExample
```

[실행 코드](https://github.com/Rust-Inside/sample-ios-sdk/blob/main/example/Sources/ReportExample/main.swift) · [v0.3.0 릴리스](https://github.com/Rust-Inside/sample-ios-sdk/releases/tag/v0.3.0) · [MIT](LICENSE)
