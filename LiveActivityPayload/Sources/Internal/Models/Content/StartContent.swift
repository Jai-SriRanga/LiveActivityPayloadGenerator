//
//  File.swift
//  JSONPayload
//
//  Created by Jai Sri Ranga on 15/11/25.
//

import Foundation

/// Content for starting a Live Activity via push notification
public struct StartActivityContent: ActivityPushNotificationContent {
    public let timestamp: Date
    public let event: String = "start"
    public let contentState: [String: Any]
    public let attributesType: String
    public let attributes: [String: Any]
    public let staleDate: Date?
    public let alert: PushNotificationAlert?
    public let dismissalDate: Date?

    enum CodingKeys: String, CodingKey {
        case timestamp
        case event
        case contentState = "content-state"
        case attributesType = "attributes-type"
        case attributes
        case staleDate = "stale-date"
        case alert
        case dismissalDate = "dismissal-date"
    }
    
    public init(
        timestamp: Date = Date(),
        contentState: [String: Any],
        attributesType: String,
        attributes: [String: Any],
        staleDate: Date? = nil,
        alert: PushNotificationAlert? = nil,
        dismissalDate : Date? = nil
    ) {
        self.timestamp = timestamp
        self.contentState = contentState
        self.attributesType = attributesType
        self.attributes = attributes
        self.staleDate = staleDate
        self.alert = alert
        self.dismissalDate = dismissalDate
    }
    
    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(timestamp, forKey: .timestamp)
        try container.encode(event, forKey: .event)
        try container.encode(attributesType, forKey: .attributesType)
        
        let contentStateData = try JSONSerialization.data(withJSONObject: contentState)
        let contentStateJSON = try JSONSerialization.jsonObject(with: contentStateData)
        try container.encode(AnyCodable(contentStateJSON), forKey: .contentState)
        
        let attributesData = try JSONSerialization.data(withJSONObject: attributes)
        let attributesJSON = try JSONSerialization.jsonObject(with: attributesData)
        try container.encode(AnyCodable(attributesJSON), forKey: .attributes)
        
        try container.encodeIfPresent(staleDate, forKey: .staleDate)
        try container.encodeIfPresent(alert, forKey: .alert)
    }
    
    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        timestamp = try container.decode(Date.self, forKey: .timestamp)
        attributesType = try container.decode(String.self, forKey: .attributesType)
        
        let contentStateValue = try container.decode(AnyCodable.self, forKey: .contentState)
        contentState = contentStateValue.value as? [String: Any] ?? [:]
        
        let attributesValue = try container.decode(AnyCodable.self, forKey: .attributes)
        attributes = attributesValue.value as? [String: Any] ?? [:]
        
        staleDate = try container.decodeIfPresent(Date.self, forKey: .staleDate)
        dismissalDate = try container.decodeIfPresent(Date.self, forKey: .dismissalDate)
        alert = try container.decodeIfPresent(PushNotificationAlert.self, forKey: .alert)
    }
}
