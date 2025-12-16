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
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(authViewModel)
        }
    }
}

