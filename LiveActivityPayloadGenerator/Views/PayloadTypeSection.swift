//
//  PayloadTypeSection.swift
//  LiveActivityPayloadGenerator
//
//  Created by Jai Sri Ranga on 15/11/25.
//

import SwiftUI
import LiveActivityPayload

struct PayloadTypeSection: View {
    @Binding var selectedPayloadType: PayloadType
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Payload Type")
                .font(.headline)
            
            Picker("", selection: $selectedPayloadType) {
                Text("Start").tag(PayloadType.start)
                Text("Update").tag(PayloadType.update)
                Text("End").tag(PayloadType.end)
            }
            .pickerStyle(.segmented)
        }
    }
}
