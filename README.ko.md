# Swift / iOS SDK · v0.3.0

[English](README.md)

Swift 6에서 Rust API를 호출합니다. iOS 18 이상, macOS 14 이상을 지원합니다.

## 설치

Xcode의 File → Add Package Dependencies에서 아래 URL과 정확한 버전 `0.3.0`을 선택하고 앱 타깃에 `SampleRustCoreSDK`를 추가하세요.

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

서버가 신고를 SQLite에 저장하면 접수증을 받습니다. iPhone에서는 기기가 접속할 수 있는 서버 주소를 쓰세요.

## 실행 예제

[Rust 서버](https://github.com/Rust-Inside/sample-rust-core/blob/main/README.ko.md)를 실행하세요. 예제는 main 브랜치에서 서버와 같은 `SAMPLE_API_TOKEN`을 사용합니다. `SAMPLE_API_ORIGIN` 기본값은 `http://127.0.0.1:8080`입니다.

```sh
swift run --package-path example ReportExample
```

[실행 코드](https://github.com/Rust-Inside/sample-ios-sdk/blob/main/example/Sources/ReportExample/main.swift) · [v0.3.0 릴리스](https://github.com/Rust-Inside/sample-ios-sdk/releases/tag/v0.3.0) · [MIT](LICENSE)
