//
//  ContentView.swift
//  LiveActivityPayloadGenerator
//
//  Created by Jai Sri Ranga on 15/11/25.
//

import SwiftUI
import LiveActivityPayload

struct ContentView: View {
    @StateObject private var payloadViewModel = PayloadConfigurationViewModel()
    @StateObject private var alertViewModel = AlertConfigurationViewModel()
    @StateObject private var deliveryViewModel = DeliveryMethodViewModel()
    @StateObject private var optionsViewModel = OptionsViewModel()
    
    var body: some View {
        HSplitView {
            // Left panel - Input
            VStack(alignment: .leading, spacing: 16) {
                Text("Live Activity Payload Generator")
                    .font(.title)
                    .fontWeight(.bold)
                
                Divider()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        // Payload Type Selection
                        PayloadTypeSection(selectedPayloadType: $payloadViewModel.selectedPayloadType)
                        
                        // Content State JSON
                        ContentStateSection(contentStateJSON: $payloadViewModel.contentStateJSON)
                        
                        // Attributes
                        AttributesSection(
                            attributesType: $payloadViewModel.attributesType,
                            attributesJSON: $payloadViewModel.attributesJSON
                        )
                        
                        // Alert Configuration
                        AlertConfigurationSection(viewModel: alertViewModel)
                        
                        // Delivery Method
                        DeliveryMethodSection(viewModel: deliveryViewModel)
                        
                        // Options
                        OptionsSection(viewModel: optionsViewModel)
                    }
                    .padding(.bottom)
                }
                
                // Generate Button
                Button(action: generatePayload) {
                    HStack {
                        Image(systemName: "arrow.right.circle.fill")
                        Text("Generate Payload")
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                
                // Error message
                if !payloadViewModel.errorMessage.isEmpty {
                    Text(payloadViewModel.errorMessage)
                        .foregroundColor(.red)
                        .font(.caption)
                }
            }
            .padding()
            .frame(minWidth: 400, maxWidth: 500)
            
            // Right panel - Output
            OutputPanel(
                generatedPayload: $payloadViewModel.generatedPayload,
                onCopy: copyToClipboard
            )
        }
        .frame(minWidth: 900, minHeight: 700)
    }
    
    private func generatePayload() {
        payloadViewModel.generatePayload(
            alert: alertViewModel.alert,
            delivery: deliveryViewModel.delivery,
            timestamp: optionsViewModel.timestamp,
            staleDate: optionsViewModel.staleDateValue,
            dismissalDate: optionsViewModel.dismissalDateValue,
            useDebugDates: optionsViewModel.useDebugDates
        )
    }
    
    private func copyToClipboard() {
        let pasteboard = NSPasteboard.general
        pasteboard.clearContents()
        pasteboard.setString(payloadViewModel.generatedPayload, forType: .string)
    }
}

#Preview {
    ContentView()
}


