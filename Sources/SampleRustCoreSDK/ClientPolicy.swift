import Foundation
import WasmKit

// WasmKit instances own mutable execution state. Serialize calls across app threads.
private final class LocalPolicy: @unchecked Sendable {
    static let shared = LocalPolicy()
    private let lock = NSLock()
    private let function = Result<Function, Error> {
        let module = try parseWasm(bytes: [UInt8](Data(base64Encoded: "AGFzbQEAAAABBwFgAn9/AX8DAgEABAUBcAEBAQUDAQAQBx4CBm1lbW9yeQIAEXJlcG9ydF9jYW5fcmVwb3J0AAAKCQEHACAAIAFHCwAwBG5hbWUAExJyZXBvcnRfcG9saWN5Lndhc20BFAEAEXJlcG9ydF9jYW5fcmVwb3J0AE4JcHJvZHVjZXJzAghsYW5ndWFnZQEEUnVzdAAMcHJvY2Vzc2VkLWJ5AQVydXN0Yx4xLjEwMC4xICgyMGRkZDAxNzEgMjAyNi0xMS0yNSkAlAEPdGFyZ2V0X2ZlYXR1cmVzCCsLYnVsay1tZW1vcnkrD2J1bGstbWVtb3J5LW9wdCsWY2FsbC1pbmRpcmVjdC1vdmVybG9uZysKbXVsdGl2YWx1ZSsPbXV0YWJsZS1nbG9iYWxzKxNub250cmFwcGluZy1mcHRvaW50Kw9yZWZlcmVuY2UtdHlwZXMrCHNpZ24tZXh0")!))
        let instance = try module.instantiate(store: Store(engine: Engine()))
        guard let function = instance.exports[function: "report_can_report"] else { throw RpcError.invalidPolicy }
        return function
    }

    func check(_ first: Int32, _ second: Int32) throws -> Bool {
        lock.lock()
        defer { lock.unlock() }
        let result = try function.get()([.i32(UInt32(bitPattern: first)), .i32(UInt32(bitPattern: second))])
        guard case .i32(let value) = result.first else { throw RpcError.invalidPolicy }
        return value != 0
    }
}

extension RpcClient {
    public func canReport(_ first: Int32, _ second: Int32) throws -> Bool {
        try LocalPolicy.shared.check(first, second)
    }
}
