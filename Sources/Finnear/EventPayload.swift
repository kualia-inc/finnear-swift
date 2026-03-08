import Foundation

/// The event payload to send to Finnear.
public struct EventPayload: Encodable, Sendable {
    public let channel: String
    public let title: String
    public let description: String?
    public let emoji: String?
    public let userId: String?
    public let metadata: [String: String]?

    public init(
        channel: String,
        title: String,
        description: String? = nil,
        emoji: String? = nil,
        userId: String? = nil,
        metadata: [String: String]? = nil
    ) {
        self.channel = channel
        self.title = title
        self.description = description
        self.emoji = emoji
        self.userId = userId
        self.metadata = metadata
    }
}
