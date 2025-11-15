//
//  PayloadConfigurationViewModel.swift
//  LiveActivityPayloadGenerator
//
//  Created by Jai Sri Ranga on 15/11/25.
//

import SwiftUI
import LiveActivityPayload

class PayloadConfigurationViewModel: ObservableObject {
    // Content State & Attributes
    @Published var contentStateJSON: String = """
    {
      "status": "active",
      "value": 42
    }
    """
    
    @Published var attributesJSON: String = """
    {
      "name": "My Activity",
      "identifier": "activity-123"
    }
    """
    
    @Published var attributesType: String = "MyActivityAttributes"
    @Published var selectedPayloadType: PayloadType = .update
    
    // Output
    @Published var generatedPayload: String = ""
    @Published var errorMessage: String = ""
    
    let generator = PayloadGenerator()
    
    func generatePayload(
        alert: PushNotificationAlert?,
        delivery: DeliveryMethod?,
        timestamp: Date?,
        staleDate: Date?,
        dismissalDate: Date?,
        useDebugDates: Bool
    ) {
        errorMessage = ""
        
        do {
            // Validate JSON inputs
            guard generator.validateJSON(contentStateJSON) else {
                errorMessage = "Invalid Content State JSON"
                return
            }
            
            if selectedPayloadType == .start {
                guard generator.validateJSON(attributesJSON) else {
                    errorMessage = "Invalid Attributes JSON"
                    return
                }
                
                if attributesType.trimmingCharacters(in: .whitespaces).isEmpty {
                    errorMessage = "Attributes Type is required for Start payload"
                    return
                }
            }
            
            // Generate the payload
            generatedPayload = try generator.generatePayload(
                contentStateJSON: contentStateJSON,
                attributesJSON: attributesJSON.isEmpty ? nil : attributesJSON,
                attributesType: attributesType.isEmpty ? nil : attributesType,
                payloadType: selectedPayloadType,
                alert: alert,
                timestamp: timestamp,
                staleDate: staleDate,
                dismissalDate: dismissalDate,
                useDebugDates: useDebugDates,
                deliveryMethod: delivery
            )
            
        } catch let error as PayloadError {
            errorMessage = error.errorDescription ?? "Unknown error"
            generatedPayload = ""
        } catch {
            errorMessage = error.localizedDescription
            generatedPayload = ""
        }
    }
}
