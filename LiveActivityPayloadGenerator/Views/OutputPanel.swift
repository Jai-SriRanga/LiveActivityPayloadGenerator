//
//  OutputPanel.swift
//  LiveActivityPayloadGenerator
//
//  Created by Jai Sri Ranga on 15/11/25.
//

import SwiftUI

struct OutputPanel: View {
    @Binding var generatedPayload: String
    let onCopy: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Generated APNS Payload")
                    .font(.title2)
                    .fontWeight(.semibold)
                
                Spacer()
                
                if !generatedPayload.isEmpty {
                    Button(action: onCopy) {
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
}
