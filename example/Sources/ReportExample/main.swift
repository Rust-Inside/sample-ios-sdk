import Foundation
import SampleRustCoreSDK

let env = ProcessInfo.processInfo.environment
guard let origin = URL(string: env["SAMPLE_API_ORIGIN"] ?? "http://127.0.0.1:8080"),
      ["http", "https"].contains(origin.scheme?.lowercased()), origin.host != nil else {
    fatalError("Set SAMPLE_API_ORIGIN to an absolute HTTP or HTTPS URL")
}
guard let token = env["SAMPLE_API_TOKEN"], !token.isEmpty else {
    fatalError("Set SAMPLE_API_TOKEN to the running sample server's token")
}
let client = RpcClient(baseURL: origin, authorization: "Bearer \(token)")
let profile = try await client.getMe()
let receipt = try await client.report("post-42", .spam)
print("\(profile.displayName) · \(receipt.reportId)")
