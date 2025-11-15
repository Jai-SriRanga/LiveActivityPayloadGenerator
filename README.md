# Live Activity Payload Generator

A macOS application that generates Live Activity APNS (Apple Push Notification Service) payloads from generic JSON content for any kind of Activity attributes.

## Features

- **Generic JSON Support**: Works with any ActivityAttributes structure - just provide the JSON
- **Three Payload Types**:
  - **Start**: Initialize a new Live Activity with attributes and initial content state
  - **Update**: Update an existing Live Activity's content state
  - **End**: Terminate a Live Activity with optional dismissal delay
- **Alert Configuration**: Optional push notification alerts with title, body, and subtitle
- **Delivery Methods**:
  - **Device Token**: Target specific devices
  - **Broadcast Channel**: Send to all subscribed devices
- **Debug Mode**: Toggle between Unix timestamps and ISO8601 dates for readability
- **Copy to Clipboard**: Easy copying of generated payloads

## Usage

### Starting a Live Activity

1. Select **Start** as the payload type
2. Enter your content state JSON (the initial state of your activity)
3. Enter your attributes type name (e.g., "MyActivityAttributes")
4. Enter your attributes JSON (static data that describes your activity)
5. Optionally configure alert settings
6. Optionally specify delivery method (token or broadcast)
7. Click **Generate Payload**

Example Content State:
```json
{
  "status": "waiting",
  "progress": 0
}
```

Example Attributes:
```json
{
  "orderId": "ORDER-123",
  "storeName": "My Store"
}
```

### Updating a Live Activity

1. Select **Update** as the payload type
2. Enter your updated content state JSON
3. Optionally configure alert settings
4. Click **Generate Payload**

### Ending a Live Activity

1. Select **End** as the payload type
2. Enter your final content state JSON
3. Set dismissal delay in seconds (how long before the activity is removed)
4. Optionally configure alert settings
5. Click **Generate Payload**

## Generated Payload Structure

The generator creates properly formatted APNS payloads that follow Apple's Live Activity specification:

### Start Payload
```json
{
  "aps": {
    "timestamp": 1700000000,
    "event": "start",
    "content-state": { ... },
    "attributes-type": "YourAttributesType",
    "attributes": { ... },
    "alert": { ... }
  }
}
```

### Update Payload
```json
{
  "aps": {
    "timestamp": 1700000000,
    "event": "update",
    "content-state": { ... },
    "alert": { ... }
  }
}
```

### End Payload
```json
{
  "aps": {
    "timestamp": 1700000000,
    "event": "end",
    "content-state": { ... },
    "dismissal-date": 1700000060,
    "alert": { ... }
  }
}
```

## Delivery Methods

### Device Token
When using device token delivery, the token is added as a comment in the output. You'll need to include this token in your APNS HTTP/2 request headers:
- Use the `:path` header: `/3/device/<your-token>`

### Broadcast Channel
When using broadcast channel, instructions are added as comments. You'll need to:
- Set the `push-type` header to `liveactivity`
- Include your push type in the APNS request

## Integration with APNS

To send the generated payload to Apple's servers:

1. Use HTTP/2 protocol
2. Connect to:
   - Development: `api.sandbox.push.apple.com:443`
   - Production: `api.push.apple.com:443`
3. Set headers:
   - `apns-topic`: Your app's bundle ID with `.push-type.liveactivity` suffix
   - `apns-push-type`: `liveactivity`
   - `authorization`: Bearer token or certificate-based auth
4. POST the generated JSON payload

## Requirements

- macOS 12.0 or later
- Xcode 15.0 or later (for building from source)

## Building from Source

```bash
cd LiveActivityPayloadGenerator
xcodebuild -project LiveActivityPayloadGenerator.xcodeproj -scheme LiveActivityPayloadGenerator -configuration Release
```

## Live Activity Package

The app uses the `LiveActivityPayload` Swift Package which provides:
- `PayloadGenerator`: Core payload generation logic
- `StartActivityContent`: Start event structure
- `UpdateActivityContent`: Update event structure
- `EndActivityContent`: End event structure
- `PushNotificationAlert`: Alert configuration
- `AnyCodable`: Type-erased JSON encoding/decoding

## License

This project is provided as-is for generating Live Activity APNS payloads.

## Tips

- **Validate JSON**: The app validates your JSON before generating the payload
- **Debug Dates**: Enable "Use Debug Dates" to see human-readable ISO8601 timestamps
- **Copy Payload**: Use the "Copy" button to quickly copy the generated payload to your clipboard
- **Test Incrementally**: Start with simple JSON and gradually add complexity
- **Content State vs Attributes**: 
  - Attributes are static and set once when the activity starts
  - Content State is dynamic and changes with each update
