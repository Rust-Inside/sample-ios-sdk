public enum `ReportReason`: String, Codable, Sendable {
    case `spam` = "SPAM"
    case `harassment` = "HARASSMENT"
    case `other` = "OTHER"
}

public struct `Me`: Codable, Sendable {
    public let `id`: String
    public let `handle`: String
    public let `displayName`: String

    public init(`id`: String, `handle`: String, `displayName`: String) {
        self.`id` = `id`
        self.`handle` = `handle`
        self.`displayName` = `displayName`
    }

    private enum CodingKeys: String, CodingKey {
        case `id` = "id"
        case `handle` = "handle"
        case `displayName` = "display_name"
    }
}

public struct `ReportReceipt`: Codable, Sendable {
    public let `reportId`: String
    public let `reporterId`: String
    public let `targetId`: String
    public let `reason`: `ReportReason`

    public init(`reportId`: String, `reporterId`: String, `targetId`: String, `reason`: `ReportReason`) {
        self.`reportId` = `reportId`
        self.`reporterId` = `reporterId`
        self.`targetId` = `targetId`
        self.`reason` = `reason`
    }

    private enum CodingKeys: String, CodingKey {
        case `reportId` = "report_id"
        case `reporterId` = "reporter_id"
        case `targetId` = "target_id"
        case `reason` = "reason"
    }
}
