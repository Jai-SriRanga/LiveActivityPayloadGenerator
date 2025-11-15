//
//  ContentView.swift
//  LiveActivityPayloadGenerator
//
//  Created by Jai Sri Ranga on 15/11/25.
//

import SwiftUI
import LiveActivityPayload

struct ContentView: View {
    @State private var contentStateJSON: String = """
    {
      "status": "active",
      "value": 42
    }
    """
    
    @State private var attributesJSON: String = """
    {
      "name": "My Activity",
      "identifier": "activity-123"
    }
    """
    
    @State private var attributesType: String = "MyActivityAttributes"
    @State private var selectedPayloadType: PayloadType = .update
    @State private var generatedPayload: String = ""
    @State private var errorMessage: String = ""
    
    // Alert configuration
    @State private var includeAlert: Bool = false
    @State private var alertTitle: String = ""
    @State private var alertBody: String = ""
    @State private var alertSubtitle: String = ""
    
    // Delivery method
    @State private var deliveryMethod: DeliveryMethodType = .none
    @State private var deviceToken: String = ""
    @State private var broadcastChannel: String = ""
    
    // Options
    @State private var useDebugDates: Bool = true
    @State private var dismissalSeconds: String = "60"
    
    // Timestamp and Stale Date
    @State private var useCurrentTimestamp: Bool = true
    @State private var customTimestamp: Date = Date()
    @State private var includeStaleDate: Bool = false
    @State private var staleDate: Date = Date().addingTimeInterval(3600) // 1 hour from now
    
    let generator = PayloadGenerator()
    
    var body: some View {
        HSplitView {
            // Left panel - Input
            VStack(alignment: .leading, spacing: 16) {
                Text("Live Activity Payload Generator")
                    .font(.title)
                    .fontWeight(.bold)
                
                Divider()
                
                // Payload Type Selection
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
                
                // Content State JSON
                VStack(alignment: .leading, spacing: 8) {
                    Text("Content State JSON")
                        .font(.headline)
                    
                    TextEditor(text: $contentStateJSON)
                        .font(.system(.body, design: .monospaced))
                        .frame(minHeight: 100)
                        .border(Color.gray.opacity(0.3), width: 1)
                }
                
                // Attributes (for all payload types)
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Attributes Type")
                            .font(.headline)
                        if selectedPayloadType == .start {
                            Text("(Required)")
                                .font(.caption)
                                .foregroundColor(.red)
                        } else {
                            Text("(Optional)")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    
                    TextField("e.g., MyActivityAttributes", text: $attributesType)
                        .textFieldStyle(.roundedBorder)
                    
                    HStack {
                        Text("Attributes JSON")
                            .font(.headline)
                        if selectedPayloadType == .start {
                            Text("(Required)")
                                .font(.caption)
                                .foregroundColor(.red)
                        } else {
                            Text("(Optional)")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.top, 4)
                    
                    TextEditor(text: $attributesJSON)
                        .font(.system(.body, design: .monospaced))
                        .frame(minHeight: 100)
                        .border(Color.gray.opacity(0.3), width: 1)
                }

                
                // Alert Configuration
                VStack(alignment: .leading, spacing: 8) {
                    Toggle("Include Alert", isOn: $includeAlert)
                        .font(.headline)
                    
                    if includeAlert {
                        VStack(spacing: 8) {
                            TextField("Title", text: $alertTitle)
                                .textFieldStyle(.roundedBorder)
                            TextField("Body", text: $alertBody)
                                .textFieldStyle(.roundedBorder)
                            TextField("Subtitle (optional)", text: $alertSubtitle)
                                .textFieldStyle(.roundedBorder)
                        }
                        .padding(.leading, 20)
                    }
                }
                
                // Delivery Method
                VStack(alignment: .leading, spacing: 8) {
                    Text("Delivery Method")
                        .font(.headline)
                    
                    Picker("", selection: $deliveryMethod) {
                        Text("None").tag(DeliveryMethodType.none)
                        Text("Device Token").tag(DeliveryMethodType.token)
                        Text("Broadcast Channel").tag(DeliveryMethodType.broadcast)
                    }
                    .pickerStyle(.segmented)
                    
                    if deliveryMethod == .token {
                        TextField("Device Token", text: $deviceToken)
                            .textFieldStyle(.roundedBorder)
                            .font(.system(.body, design: .monospaced))
                    } else if deliveryMethod == .broadcast {
                        TextField("Broadcast Channel/Push Type", text: $broadcastChannel)
                            .textFieldStyle(.roundedBorder)
                    }
                }
                
                // Options
                VStack(alignment: .leading, spacing: 8) {
                    Text("Options")
                        .font(.headline)
                    
                    Toggle("Use Debug Dates (ISO8601)", isOn: $useDebugDates)
                    
                    // Timestamp configuration
                    VStack(alignment: .leading, spacing: 4) {
                        Toggle("Use Current Timestamp", isOn: $useCurrentTimestamp)
                        
                        if !useCurrentTimestamp {
                            DatePicker("Custom Timestamp", selection: $customTimestamp, displayedComponents: [.date, .hourAndMinute])
                                .padding(.leading, 20)
                        }
                    }
                    
                    // Stale Date configuration
                    VStack(alignment: .leading, spacing: 4) {
                        Toggle("Include Stale Date", isOn: $includeStaleDate)
                        
                        if includeStaleDate {
                            DatePicker("Stale Date", selection: $staleDate, displayedComponents: [.date, .hourAndMinute])
                                .padding(.leading, 20)
                        }
                    }
                    
                    if selectedPayloadType == .end {
                        HStack {
                            Text("Dismissal Delay (seconds):")
                            TextField("60", text: $dismissalSeconds)
                                .textFieldStyle(.roundedBorder)
                                .frame(width: 80)
                        }
                    }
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
                if !errorMessage.isEmpty {
                    Text(errorMessage)
                        .foregroundColor(.red)
                        .font(.caption)
                }
                
                Spacer()
            }
            .padding()
            .frame(minWidth: 400, maxWidth: 500)
            
            // Right panel - Output
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Text("Generated APNS Payload")
                        .font(.title2)
                        .fontWeight(.semibold)
                    
                    Spacer()
                    
                    if !generatedPayload.isEmpty {
                        Button(action: copyToClipboard) {
                            Label("Copy", systemImage: "doc.on.doc")
                        }
                        .buttonStyle(.bordered)
                    }
                }
                
                Divider()
                
                if generatedPayload.isEmpty {
                    VStack {
                        Spacer()
                        Image(systemName: "doc.text.magnifyingglass")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)
                        Text("Generated payload will appear here")
                            .foregroundColor(.gray)
                            .padding(.top)
                        Spacer()
                    }
                    .frame(maxWidth: .infinity)
                } else {
                    ScrollView {
                        Text(generatedPayload)
                            .font(.system(.body, design: .monospaced))
                            .textSelection(.enabled)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding()
                    }
                    .background(Color(nsColor: .textBackgroundColor))
                    .border(Color.gray.opacity(0.3), width: 1)
                }
            }
            .padding()
            .frame(minWidth: 400)
        }
        .frame(minWidth: 900, minHeight: 700)
    }
    
    private func generatePayload() {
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
            
            // Create alert if needed
            let alert: PushNotificationAlert? = includeAlert ? PushNotificationAlert(
                title: alertTitle.isEmpty ? nil : alertTitle,
                body: alertBody.isEmpty ? nil : alertBody,
                subtitle: alertSubtitle.isEmpty ? nil : alertSubtitle
            ) : nil
            
            // Create delivery method
            let delivery: DeliveryMethod?
            switch deliveryMethod {
            case .none:
                delivery = nil
            case .token:
                delivery = deviceToken.isEmpty ? nil : .token(deviceToken)
            case .broadcast:
                delivery = broadcastChannel.isEmpty ? nil : .broadcast(broadcastChannel)
            }
            
            // Calculate dismissal date for end events
            let dismissalDate: Date?
            if selectedPayloadType == .end {
                let seconds = Double(dismissalSeconds) ?? 60
                dismissalDate = Date().addingTimeInterval(seconds)
            } else {
                dismissalDate = nil
            }
            
            // Determine timestamp to use
            let timestamp: Date? = useCurrentTimestamp ? nil : customTimestamp
            
            // Determine staleDate to use
            let staleDateToUse: Date? = includeStaleDate ? staleDate : nil
            
            // Generate the payload
            generatedPayload = try generator.generatePayload(
                contentStateJSON: contentStateJSON,
                attributesJSON: attributesJSON.isEmpty ? nil : attributesJSON,
                attributesType: attributesType.isEmpty ? nil : attributesType,
                payloadType: selectedPayloadType,
                alert: alert,
                timestamp: timestamp,
                staleDate: staleDateToUse,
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
    
    private func copyToClipboard() {
        let pasteboard = NSPasteboard.general
        pasteboard.clearContents()
        pasteboard.setString(generatedPayload, forType: .string)
    }
}

enum DeliveryMethodType {
    case none
    case token
    case broadcast
}

#Preview {
    ContentView()
}

