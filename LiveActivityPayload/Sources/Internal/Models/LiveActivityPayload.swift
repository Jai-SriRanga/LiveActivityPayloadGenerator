//
//  File.swift
//  JSONPayload
//
//  Created by Jai Sri Ranga on 15/11/25.
//

import Foundation
/// Represents a push notification payload for Live Activities
public struct LiveActivityPushNotification: Codable {
    let aps: [String: Any]
    
    public init(aps: [String: Any]) {
        self.aps = aps
    }
    
    public init(aps: ActivityPushNotificationContent) throws {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .secondsSince1970
        let data = try encoder.encode(aps)
        let json = try JSONSerialization.jsonObject(with: data, options: [])
        guard let dict = json as? [String: Any] else {
            throw NSError(domain: "LiveActivityPayload", code: 1, userInfo: [NSLocalizedDescriptionKey: "Failed to convert to dictionary"])
        }
        self.aps = dict
    }
    
    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        let apsData = try JSONSerialization.data(withJSONObject: aps)
        let apsJSON = try JSONSerialization.jsonObject(with: apsData)
        try container.encode(AnyCodable(apsJSON), forKey: .aps)
    }
    
    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let apsValue = try container.decode(AnyCodable.self, forKey: .aps)
        aps = apsValue.value as? [String: Any] ?? [:]
    }
    
    enum CodingKeys: String, CodingKey {
        case aps
    }
}

/// Protocol for all Activity Push Notification content types
public protocol ActivityPushNotificationContent: Codable {}

