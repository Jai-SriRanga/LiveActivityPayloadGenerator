//
//  PayloadGenerator.swift
//  LiveActivityPayload
//
//  Created by Ranganatha Jagannatha on 15/11/25.
//

import Foundation

public enum PayloadType {
    case start
    case update
    case end
}

public enum DeliveryMethod {
    case token(String)
    case broadcast(String)
}

public class PayloadGenerator {
    
    public init() {}
    
    /// Generate a Live Activity APNS payload from generic JSON content
    /// - Parameters:
    ///   - contentStateJSON: JSON string representing the content state
    ///   - attributesJSON: JSON string representing the attributes (optional for update/end, required for start)
    ///   - attributesType: The type name of the attributes (optional for update/end, required for start)
    ///   - payloadType: The type of payload (start, update, or end)
    ///   - alert: Optional alert configuration
    ///   - timestamp: Optional timestamp for the event (defaults to current time if nil)
    ///   - staleDate: Optional stale date after which the update is no longer relevant
    ///   - dismissalDate: Optional dismissal date for end events
    ///   - useDebugDates: If true, uses ISO8601 dates for readability
    ///   - deliveryMethod: Optional delivery method (token or broadcast)
    /// - Returns: Pretty-printed JSON string
    public func generatePayload(
        contentStateJSON: String,
        attributesJSON: String? = nil,
        attributesType: String? = nil,
        payloadType: PayloadType,
        alert: PushNotificationAlert? = nil,
        timestamp: Date? = nil,
        staleDate: Date? = nil,
        dismissalDate: Date? = nil,
        useDebugDates: Bool = false,
        deliveryMethod: DeliveryMethod? = nil
    ) throws -> String {
        // Parse content state JSON
        guard let contentStateData = contentStateJSON.data(using: .utf8),
              let contentState = try? JSONSerialization.jsonObject(with: contentStateData, options: []) as? [String: Any] else {
            throw PayloadError.invalidContentStateJSON
        }
        
        // Use provided timestamp or default to current time
        let eventTimestamp = timestamp ?? Date()
        
        // Parse attributes if provided
        var parsedAttributes: [String: Any]? = nil
        if let attributesJSON = attributesJSON, !attributesJSON.isEmpty {
            guard let attributesData = attributesJSON.data(using: .utf8),
                  let attributes = try? JSONSerialization.jsonObject(with: attributesData, options: []) as? [String: Any] else {
                throw PayloadError.invalidAttributesJSON
            }
            parsedAttributes = attributes
        }
        
        // Create the appropriate content based on payload type
        let content: ActivityPushNotificationContent
        
        switch payloadType {
        case .start:
            // For start events, attributes are required
            guard let parsedAttributes = parsedAttributes else {
                throw PayloadError.missingAttributesForStart
            }
            
            guard let attributesType = attributesType, !attributesType.isEmpty else {
                throw PayloadError.missingAttributesForStart
            }
            
            content = StartActivityContent(
                timestamp: eventTimestamp,
                contentState: contentState,
                attributesType: attributesType,
                attributes: parsedAttributes,
                staleDate: staleDate,
                alert: alert
            )
            
        case .update:
            content = UpdateActivityContent(
                timestamp: eventTimestamp,
                contentState: contentState,
                attributesType: attributesType,
                attributes: parsedAttributes,
                staleDate: staleDate,
                alert: alert,
                dismissalDate: dismissalDate
            )
            
        case .end:
            content = EndActivityContent(
                timestamp: eventTimestamp,
                contentState: contentState,
                dismissalDate: dismissalDate,
                attributesType: attributesType,
                attributes: parsedAttributes,
                staleDate: staleDate,
                alert: alert
            )
        }
        
        // Create the push notification
        let pushNotification = try LiveActivityPushNotification(aps: content)
        
        // Configure encoder
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        
        if useDebugDates {
            encoder.dateEncodingStrategy = .iso8601
        } else {
            encoder.dateEncodingStrategy = .secondsSince1970
        }
        
        // Encode to data
        let jsonData = try encoder.encode(pushNotification)
        
        // Get the base JSON string
        guard var jsonString = String(data: jsonData, encoding: .utf8) else {
            throw PayloadError.encodingFailed
        }
        
        // Add delivery method if specified
        if let deliveryMethod = deliveryMethod {
            // Parse the JSON to add delivery fields
            var jsonDict = try JSONSerialization.jsonObject(with: jsonData) as? [String: Any] ?? [:]
            
            switch deliveryMethod {
            case .token(let token):
                // For token-based delivery, we just return the payload
                // The token would be used in the HTTP headers
                // But we can add it as a comment in the output
                jsonString = "// Push to device token: \(token)\n" + jsonString
                
            case .broadcast(let pushType):
                // For broadcast, add the push-type header info
                jsonString = "// Push Type (Broadcast): \(pushType)\n// Use push-type header: liveactivity\n" + jsonString
            }
        }
        
        return jsonString
    }
    
    /// Parse and validate JSON input
    public func validateJSON(_ jsonString: String) -> Bool {
        guard let data = jsonString.data(using: .utf8) else {
            return false
        }
        
        do {
            _ = try JSONSerialization.jsonObject(with: data, options: [])
            return true
        } catch {
            return false
        }
    }
    
    /// Pretty print any JSON string
    public func prettyPrintJSON(_ jsonString: String) throws -> String {
        guard let data = jsonString.data(using: .utf8) else {
            throw PayloadError.invalidJSON
        }
        
        let jsonObject = try JSONSerialization.jsonObject(with: data, options: [])
        let prettyData = try JSONSerialization.data(withJSONObject: jsonObject, options: [.prettyPrinted, .sortedKeys])
        
        guard let prettyString = String(data: prettyData, encoding: .utf8) else {
            throw PayloadError.encodingFailed
        }
        
        return prettyString
    }
}

public enum PayloadError: LocalizedError {
    case invalidContentStateJSON
    case invalidAttributesJSON
    case missingAttributesForStart
    case invalidJSON
    case encodingFailed
    
    public var errorDescription: String? {
        switch self {
        case .invalidContentStateJSON:
            return "Invalid content state JSON. Please provide valid JSON."
        case .invalidAttributesJSON:
            return "Invalid attributes JSON. Please provide valid JSON."
        case .missingAttributesForStart:
            return "Attributes and attributes type are required for start events."
        case .invalidJSON:
            return "Invalid JSON format."
        case .encodingFailed:
            return "Failed to encode payload to JSON string."
        }
    }
}
