import Foundation

/// Errors thrown by the Finnear SDK.
public enum FinnearError: LocalizedError, Sendable {
    /// Invalid or missing API key (HTTP 401).
    case authentication(String)
    /// Invalid event payload (HTTP 400).
    case validation(String)
    /// Other HTTP error with status code.
    case api(String, statusCode: Int)
    /// Unexpected error.
    case unknown(String)

    public var errorDescription: String? {
        switch self {
        case .authentication(let message),
             .validation(let message),
             .api(let message, _),
             .unknown(let message):
            return message
        }
    }
}
