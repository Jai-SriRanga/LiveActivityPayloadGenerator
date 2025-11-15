//
//  DeliveryMethodViewModel.swift
//  LiveActivityPayloadGenerator
//
//  Created by Jai Sri Ranga on 15/11/25.
//

import SwiftUI
import LiveActivityPayload

enum DeliveryMethodType {
    case none
    case token
    case broadcast
}

class DeliveryMethodViewModel: ObservableObject {
    @Published var deliveryMethod: DeliveryMethodType = .none
    @Published var deviceToken: String = ""
    @Published var broadcastChannel: String = ""
    
    var delivery: DeliveryMethod? {
        switch deliveryMethod {
        case .none:
            return nil
        case .token:
            return deviceToken.isEmpty ? nil : .token(deviceToken)
        case .broadcast:
            return broadcastChannel.isEmpty ? nil : .broadcast(broadcastChannel)
        }
    }
}
