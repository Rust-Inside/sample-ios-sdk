import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

public enum RpcError: LocalizedError {
    case invalidResponse
    case invalidPolicy
    case httpStatus(Int)

    public var errorDescription: String? {
        switch self {
        case .invalidResponse: "The RPC server did not send an HTTP response."
        case .invalidPolicy: "Invalid bundled client policy."
        case .httpStatus(let code): "The RPC server returned HTTP \(code)."
        }
    }
}

public struct RpcClient: Sendable {
    private let _baseURL: URL
    private let _authorization: String?

    public init(baseURL: URL, authorization: String? = nil) {
        self._baseURL = baseURL
        self._authorization = authorization
    }

    public func `getMe`() async throws -> `Me` {
        try await call(operation: "getMe", arguments: [String: Int32]())
    }

    public func `report`(_ argument1: String, _ argument2: `ReportReason`) async throws -> `ReportReceipt` {
        try await call(operation: "report", arguments: _CallArguments1(argument1: argument1, argument2: argument2))
    }

    private struct _CallArguments1: Encodable {
        let argument1: String
        let argument2: `ReportReason`

        private enum CodingKeys: String, CodingKey {
            case `argument1` = "target_id"
            case `argument2` = "reason"
        }
    }

    private func call<Arguments: Encodable, Value: Decodable>(operation: String, arguments: Arguments) async throws -> Value {
        let url = _baseURL.appendingPathComponent("rpc").appendingPathComponent(operation)
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        if let authorization = _authorization {
            request.setValue(authorization, forHTTPHeaderField: "Authorization")
        }
        request.httpBody = try JSONEncoder().encode(arguments)

        let (data, response) = try await URLSession.shared.data(for: request)
        guard let response = response as? HTTPURLResponse else {
            throw RpcError.invalidResponse
        }
        guard (200..<300).contains(response.statusCode) else {
            throw RpcError.httpStatus(response.statusCode)
        }
        return try JSONDecoder().decode(Value.self, from: data)
    }
}
