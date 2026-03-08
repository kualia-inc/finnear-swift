# Finnear Swift SDK

Official Swift SDK for [Finnear](https://finnear.app) - Push notification platform for founders & developers.

## Installation

Add Finnear to your project using Swift Package Manager:

```swift
dependencies: [
    .package(url: "https://github.com/finnear/finnear-swift.git", from: "0.1.1")
]
```

Or in Xcode: **File > Add Package Dependencies** and enter the repository URL.

## Quick Start

```swift
import Finnear

let finnear = Finnear(apiKey: "your-api-key")

try await finnear.track(EventPayload(
    channel: "signups",
    title: "New user signed up",
    description: "user@example.com",
    emoji: "🙋",
    metadata: ["plan": "pro"]
))
```

## API

### `Finnear(apiKey:baseURL:session:)`

| Parameter | Type         | Required | Description          |
| --------- | ------------ | -------- | -------------------- |
| `apiKey`  | `String`     | Yes      | Your Finnear API key |
| `baseURL` | `URL`        | No       | Custom base URL      |
| `session` | `URLSession` | No       | Custom URL session   |

### `finnear.track(_:)`

Send an event to Finnear. Returns an `EventResponse` with the created event ID.

| Field         | Type               | Required | Description        |
| ------------- | ------------------ | -------- | ------------------ |
| `channel`     | `String`           | Yes      | Event channel      |
| `title`       | `String`           | Yes      | Event title        |
| `description` | `String?`          | No       | Event description  |
| `emoji`       | `String?`          | No       | Event emoji icon   |
| `userId`      | `String?`          | No       | Associated user ID |
| `metadata`    | `[String: String]` | No       | Key-value metadata |

### Error Handling

```swift
do {
    try await finnear.track(EventPayload(channel: "signups", title: "New user"))
} catch let error as FinnearError {
    switch error {
    case .authentication(let message):
        // Invalid API key (401)
        print(message)
    case .validation(let message):
        // Invalid payload (400)
        print(message)
    case .api(let message, let statusCode):
        // Other HTTP error
        print("\(statusCode): \(message)")
    case .unknown(let message):
        print(message)
    }
}
```

## Requirements

- iOS 15+ / macOS 12+ / tvOS 15+ / watchOS 8+
- Swift 5.9+

## License

MIT
