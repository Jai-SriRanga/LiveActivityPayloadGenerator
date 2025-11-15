//
//  DeliveryMethodSection.swift
//  LiveActivityPayloadGenerator
//
//  Created by Jai Sri Ranga on 15/11/25.
//

import SwiftUI

struct DeliveryMethodSection: View {
    @ObservedObject var viewModel: DeliveryMethodViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Delivery Method")
                .font(.headline)
            
            Picker("", selection: $viewModel.deliveryMethod) {
                Text("None").tag(DeliveryMethodType.none)
                Text("Device Token").tag(DeliveryMethodType.token)
                Text("Broadcast Channel").tag(DeliveryMethodType.broadcast)
            }
            .pickerStyle(.segmented)
            
            if viewModel.deliveryMethod == .token {
                TextField("Device Token", text: $viewModel.deviceToken)
                    .textFieldStyle(.roundedBorder)
                    .font(.system(.body, design: .monospaced))
            } else if viewModel.deliveryMethod == .broadcast {
                TextField("Broadcast Channel/Push Type", text: $viewModel.broadcastChannel)
                    .textFieldStyle(.roundedBorder)
            }
        }
    }
}
