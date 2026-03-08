import XCTest
@testable import Finnear

final class FinnearTests: XCTestCase {
    func testEventPayloadEncoding() throws {
        let event = EventPayload(
            channel: "signups",
            title: "New user signed up",
            description: "user@example.com",
            emoji: "🙋",
            userId: "usr_123",
            metadata: ["plan": "pro"]
        )

        let data = try JSONEncoder().encode(event)
        let json = try JSONSerialization.jsonObject(with: data) as! [String: Any]

        XCTAssertEqual(json["channel"] as? String, "signups")
        XCTAssertEqual(json["title"] as? String, "New user signed up")
        XCTAssertEqual(json["description"] as? String, "user@example.com")
        XCTAssertEqual(json["emoji"] as? String, "🙋")
        XCTAssertEqual(json["userId"] as? String, "usr_123")
        XCTAssertEqual(json["metadata"] as? [String: String], ["plan": "pro"])
    }

    func testEventPayloadMinimalEncoding() throws {
        let event = EventPayload(channel: "purchases", title: "New purchase")

        let data = try JSONEncoder().encode(event)
        let json = try JSONSerialization.jsonObject(with: data) as! [String: Any]

        XCTAssertEqual(json["channel"] as? String, "purchases")
        XCTAssertEqual(json["title"] as? String, "New purchase")
        XCTAssertNil(json["description"])
        XCTAssertNil(json["emoji"])
        XCTAssertNil(json["userId"])
        XCTAssertNil(json["metadata"])
    }

    func testEventResponseDecoding() throws {
        let json = #"{"eventId":"evt_abc123"}"#
        let data = json.data(using: .utf8)!
        let response = try JSONDecoder().decode(EventResponse.self, from: data)

        XCTAssertEqual(response.eventId, "evt_abc123")
    }

    func testFinnearErrorDescriptions() {
        let authError = FinnearError.authentication("Invalid API key")
        XCTAssertEqual(authError.localizedDescription, "Invalid API key")

        let validationError = FinnearError.validation("Missing channel")
        XCTAssertEqual(validationError.localizedDescription, "Missing channel")

        let apiError = FinnearError.api("Server error", statusCode: 500)
        XCTAssertEqual(apiError.localizedDescription, "Server error")
    }
}
