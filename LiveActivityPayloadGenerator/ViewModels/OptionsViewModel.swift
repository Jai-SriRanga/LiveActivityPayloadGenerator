//
//  OptionsViewModel.swift
//  LiveActivityPayloadGenerator
//
//  Created by Jai Sri Ranga on 15/11/25.
//

import SwiftUI

class OptionsViewModel: ObservableObject {
    @Published var useDebugDates: Bool = true
    
    // Timestamp configuration
    @Published var useCurrentTimestamp: Bool = true
    @Published var customTimestamp: Date = Date()
    
    // Stale Date configuration
    @Published var includeStaleDate: Bool = false
    @Published var staleDate: Date = Date().addingTimeInterval(3600) // 1 hour from now
    
    // Dismissal Date configuration
    @Published var includeDismissalDate: Bool = false
    @Published var dismissalDate: Date = Date().addingTimeInterval(60) // 1 minute from now
    
    var timestamp: Date? {
        useCurrentTimestamp ? nil : customTimestamp
    }
    
    var staleDateValue: Date? {
        includeStaleDate ? staleDate : nil
    }
    
    var dismissalDateValue: Date? {
        includeDismissalDate ? dismissalDate : nil
    }
}
