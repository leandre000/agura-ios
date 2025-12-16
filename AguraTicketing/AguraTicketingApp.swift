//
//  AguraTicketingApp.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import SwiftUI

@main
struct AguraTicketingApp: App {
    @StateObject private var authViewModel = AuthenticationViewModel()
    @StateObject private var networkMonitor = NetworkMonitor.shared
    
    init() {
        // Start network monitoring
        _ = NetworkMonitor.shared
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(authViewModel)
                .environmentObject(networkMonitor)
        }
    }
}

