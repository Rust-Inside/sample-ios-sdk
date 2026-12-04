# Swift / iOS SDK · v0.3.0

[English](README.md)

Rust 서버에서 내 프로필을 조회하고 게시물을 신고하는 HTTP 클라이언트입니다. 서버가 SQLite에 신고를 저장하면 접수증을 받습니다.

## 설치

Xcode의 **File → Add Package Dependencies**에서 아래 저장소를 추가하고 정확한 버전 `0.3.0`과 제품 `SampleRustCoreSDK`를 선택하세요. 이 소스 패키지는 Swift 6, iOS 18 이상 또는 macOS 14 이상에서 사용할 수 있습니다.

```text
https://github.com/Rust-Inside/sample-ios-sdk.git
```

## 프로필 조회와 신고

```swift
import SampleRustCoreSDK

let api = RpcClient(baseURL: origin, authorization: "Bearer \(token)")
let profile = try await api.getMe()
let receipt = try await api.report("post-42", .spam)
```

실제 iPhone에서는 기기에서 접근할 수 있는 서비스 주소를 사용하세요.

## 실행 예제

먼저 [Rust 서버](https://github.com/Rust-Inside/sample-rust-core/blob/main/README.ko.md)를 실행하세요. 서버에 설정한 `SAMPLE_API_TOKEN`을 예제 셸에도 설정하고 이 저장소의 기본 브랜치에서 아래 명령을 실행합니다. 주소는 `SAMPLE_API_ORIGIN`으로 바꿀 수 있고 기본값은 `http://127.0.0.1:8080`입니다.

```sh
swift run --package-path example ReportExample
```

[실행 코드](https://github.com/Rust-Inside/sample-ios-sdk/blob/main/example/Sources/ReportExample/main.swift) · [v0.3.0 릴리스](https://github.com/Rust-Inside/sample-ios-sdk/releases/tag/v0.3.0) · [MIT](LICENSE)
