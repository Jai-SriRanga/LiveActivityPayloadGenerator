//
//  File.swift
//  JSONPayload
//
//  Created by Jai Sri Ranga on 15/11/25.
//

import Foundation


/// Content for ending a Live Activity via push notification
public struct EndActivityContent: ActivityPushNotificationContent {
    public let timestamp: Date
    public let event: String = "end"
    public let contentState: [String: Any]
    public let dismissalDate: Date
    public let attributesType: String?
    public let attributes: [String: Any]?
    public let staleDate: Date?
    public let alert: PushNotificationAlert?

    enum CodingKeys: String, CodingKey {
        case timestamp
        case event
        case contentState = "content-state"
        case dismissalDate = "dismissal-date"
        case attributesType = "attributes-type"
        case attributes
        case staleDate = "stale-date"
        case alert
    }
    
    public init(
        timestamp: Date = Date(),
        contentState: [String: Any],
        dismissalDate: Date? = nil,
        attributesType: String? = nil,
        attributes: [String: Any]? = nil,
        staleDate: Date? = nil,
        alert: PushNotificationAlert? = nil
    ) {
        self.timestamp = timestamp
        self.contentState = contentState
        self.dismissalDate = dismissalDate ?? Date().addingTimeInterval(60)
        self.attributesType = attributesType
        self.attributes = attributes
        self.staleDate = staleDate
        self.alert = alert
    }
    
    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(timestamp, forKey: .timestamp)
        try container.encode(event, forKey: .event)
        try container.encode(dismissalDate, forKey: .dismissalDate)
        
        let contentStateData = try JSONSerialization.data(withJSONObject: contentState)
        let contentStateJSON = try JSONSerialization.jsonObject(with: contentStateData)
        try container.encode(AnyCodable(contentStateJSON), forKey: .contentState)
        
        try container.encodeIfPresent(attributesType, forKey: .attributesType)
        
        if let attributes = attributes {
            let attributesData = try JSONSerialization.data(withJSONObject: attributes)
            let attributesJSON = try JSONSerialization.jsonObject(with: attributesData)
            try container.encode(AnyCodable(attributesJSON), forKey: .attributes)
        }
        
        try container.encodeIfPresent(staleDate, forKey: .staleDate)
        try container.encodeIfPresent(alert, forKey: .alert)
    }
    
    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        timestamp = try container.decode(Date.self, forKey: .timestamp)
        dismissalDate = try container.decode(Date.self, forKey: .dismissalDate)
        
        let contentStateValue = try container.decode(AnyCodable.self, forKey: .contentState)
        contentState = contentStateValue.value as? [String: Any] ?? [:]
        
        attributesType = try container.decodeIfPresent(String.self, forKey: .attributesType)
        
        if let attributesValue = try? container.decodeIfPresent(AnyCodable.self, forKey: .attributes) {
            attributes = attributesValue.value as? [String: Any]
        } else {
            attributes = nil
        }
        
        staleDate = try container.decodeIfPresent(Date.self, forKey: .staleDate)
        alert = try container.decodeIfPresent(PushNotificationAlert.self, forKey: .alert)
    }
}
