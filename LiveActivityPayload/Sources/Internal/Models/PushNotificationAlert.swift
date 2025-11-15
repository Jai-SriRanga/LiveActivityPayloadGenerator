//
//  File.swift
//  JSONPayload
//
//  Created by Jai Sri Ranga on 15/11/25.
//

import Foundation


/// Alert configuration for push notifications
public struct PushNotificationAlert: Codable {
    public let title: String?
    public let body: String?
    public let subtitle: String?
    public let badge: Int?
    public let sound: String?

    public init(
        title: String? = nil,
        body: String? = nil,
        subtitle: String? = nil,
        badge: Int? = nil,
        sound: String? = nil
    ) {
        self.title = title
        self.body = body
        self.subtitle = subtitle
        self.badge = badge
        self.sound = sound
    }
}
