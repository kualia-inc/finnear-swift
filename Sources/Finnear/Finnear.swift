import Foundation

/// Finnear SDK client for tracking product events.
public final class Finnear: Sendable {
    private let apiKey: String
    private let baseURL: URL
    private let session: URLSession

    /// Creates a new Finnear client.
    /// - Parameters:
    ///   - apiKey: Your Finnear API key.
    ///   - baseURL: Custom base URL (defaults to `https://api.finnear.app`).
    ///   - session: Custom URLSession (defaults to `.shared`).
    public init(apiKey: String, baseURL: URL = URL(string: "https://api.finnear.app")!, session: URLSession = .shared) {
        self.apiKey = apiKey
        self.baseURL = baseURL
        self.session = session
    }

    /// Tracks an event in Finnear.
    /// - Parameter event: The event payload to send.
    /// - Returns: The response containing the created event ID.
    @discardableResult
    public func track(_ event: EventPayload) async throws -> EventResponse {
        let url = baseURL.appendingPathComponent("webhook/ingest")

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")
        request.httpBody = try JSONEncoder().encode(event)

        let (data, response) = try await session.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw FinnearError.unknown("Invalid response")
        }

        guard httpResponse.statusCode == 200 else {
            let message: String
            if let body = try? JSONDecoder().decode(ErrorBody.self, from: data) {
                message = body.error
            } else {
                message = HTTPURLResponse.localizedString(forStatusCode: httpResponse.statusCode)
            }

            switch httpResponse.statusCode {
            case 401:
                throw FinnearError.authentication(message)
            case 400:
                throw FinnearError.validation(message)
            default:
                throw FinnearError.api(message, statusCode: httpResponse.statusCode)
            }
        }

        return try JSONDecoder().decode(EventResponse.self, from: data)
    }
}

private struct ErrorBody: Decodable {
    let error: String
}
