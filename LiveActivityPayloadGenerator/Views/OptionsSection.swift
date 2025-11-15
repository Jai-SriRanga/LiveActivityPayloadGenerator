//
//  OptionsSection.swift
//  LiveActivityPayloadGenerator
//
//  Created by Jai Sri Ranga on 15/11/25.
//

import SwiftUI

struct OptionsSection: View {
    @ObservedObject var viewModel: OptionsViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Options")
                .font(.headline)
            
            Toggle("Use Debug Dates (ISO8601)", isOn: $viewModel.useDebugDates)
            
            // Timestamp configuration
            VStack(alignment: .leading, spacing: 4) {
                Toggle("Use Current Timestamp", isOn: $viewModel.useCurrentTimestamp)
                
                if !viewModel.useCurrentTimestamp {
                    DatePicker("Custom Timestamp", selection: $viewModel.customTimestamp, displayedComponents: [.date, .hourAndMinute])
                        .padding(.leading, 20)
                }
            }
            
            // Stale Date configuration
            VStack(alignment: .leading, spacing: 4) {
                Toggle("Include Stale Date", isOn: $viewModel.includeStaleDate)
                
                if viewModel.includeStaleDate {
                    DatePicker("Stale Date", selection: $viewModel.staleDate, displayedComponents: [.date, .hourAndMinute])
                        .padding(.leading, 20)
                }
            }
            
            // Dismissal Date configuration
            VStack(alignment: .leading, spacing: 4) {
                Toggle("Include Dismissal Date", isOn: $viewModel.includeDismissalDate)
                
                if viewModel.includeDismissalDate {
                    DatePicker("Dismissal Date", selection: $viewModel.dismissalDate, displayedComponents: [.date, .hourAndMinute])
                        .padding(.leading, 20)
                }
            }
        }
    }
}
