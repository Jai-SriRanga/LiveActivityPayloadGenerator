//
//  ContentStateSection.swift
//  LiveActivityPayloadGenerator
//
//  Created by Jai Sri Ranga on 15/11/25.
//

import SwiftUI

struct ContentStateSection: View {
    @Binding var contentStateJSON: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Content State JSON")
                .font(.headline)
            
            TextEditor(text: $contentStateJSON)
                .font(.system(.body, design: .monospaced))
                .frame(minHeight: 100)
                .border(Color.gray.opacity(0.3), width: 1)
        }
    }
}
