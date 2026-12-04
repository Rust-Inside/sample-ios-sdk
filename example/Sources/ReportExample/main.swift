import Foundation
import SampleRustCoreSDK
import ReportPolicy

struct Feed: Decodable {
    struct Post: Decodable {
        let id: String
        let author_id: Int32
    }
    let viewer_id: Int32
    let posts: [Post]
}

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
var request = URLRequest(url: origin.appending(path: "v1/report-feed"))
request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
let (data, response) = try await URLSession.shared.data(for: request)
guard (response as? HTTPURLResponse)?.statusCode == 200 else { throw URLError(.badServerResponse) }
let feed = try JSONDecoder().decode(Feed.self, from: data)
for post in feed.posts {
    guard report_can_report(feed.viewer_id, post.author_id) else {
        print("Skipped \(post.id)")
        continue
    }
    let receipt = try await client.report(post.id, .spam)
    print("\(profile.displayName) · \(receipt.reportId)")
}
