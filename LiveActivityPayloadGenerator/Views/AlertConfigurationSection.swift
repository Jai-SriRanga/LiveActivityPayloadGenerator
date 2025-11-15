//
//  AlertConfigurationSection.swift
//  LiveActivityPayloadGenerator
//
//  Created by Jai Sri Ranga on 15/11/25.
//

import SwiftUI

struct AlertConfigurationSection: View {
    @ObservedObject var viewModel: AlertConfigurationViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Toggle("Include Alert", isOn: $viewModel.includeAlert)
                .font(.headline)
            
            if viewModel.includeAlert {
                VStack(spacing: 8) {
                    TextField("Title", text: $viewModel.alertTitle)
                        .textFieldStyle(.roundedBorder)
                    TextField("Body", text: $viewModel.alertBody)
                        .textFieldStyle(.roundedBorder)
                    TextField("Subtitle (optional)", text: $viewModel.alertSubtitle)
                        .textFieldStyle(.roundedBorder)
                }
                .padding(.leading, 20)
            }
        }
    }
}
