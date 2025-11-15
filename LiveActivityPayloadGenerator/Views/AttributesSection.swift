//
//  AttributesSection.swift
//  LiveActivityPayloadGenerator
//
//  Created by Jai Sri Ranga on 15/11/25.
//

import SwiftUI

struct AttributesSection: View {
    @Binding var attributesType: String
    @Binding var attributesJSON: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Attributes Type")
                .font(.headline)
            
            TextField("e.g., MyActivityAttributes", text: $attributesType)
                .textFieldStyle(.roundedBorder)
            
            Text("Attributes JSON")
                .font(.headline)
                .padding(.top, 4)
            
            TextEditor(text: $attributesJSON)
                .font(.system(.body, design: .monospaced))
                .frame(minHeight: 100)
                .border(Color.gray.opacity(0.3), width: 1)
        }
    }
}
