//
//  AlertConfigurationViewModel.swift
//  LiveActivityPayloadGenerator
//
//  Created by Jai Sri Ranga on 15/11/25.
//

import SwiftUI
import LiveActivityPayload

class AlertConfigurationViewModel: ObservableObject {
    @Published var includeAlert: Bool = false
    @Published var alertTitle: String = ""
    @Published var alertBody: String = ""
    @Published var alertSubtitle: String = ""
    
    var alert: PushNotificationAlert? {
        guard includeAlert else { return nil }
        return PushNotificationAlert(
            title: alertTitle.isEmpty ? nil : alertTitle,
            body: alertBody.isEmpty ? nil : alertBody,
            subtitle: alertSubtitle.isEmpty ? nil : alertSubtitle
        )
    }
}
