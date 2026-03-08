import Foundation

/// The response returned after tracking an event.
public struct EventResponse: Decodable, Sendable {
    public let eventId: String
}
