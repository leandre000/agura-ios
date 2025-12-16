//
//  ContentView.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var authViewModel: AuthenticationViewModel
    @StateObject private var networkMonitor = NetworkMonitor.shared
    @State private var showNetworkAlert = false
    
    var body: some View {
        Group {
            if authViewModel.isAuthenticated {
                MainTabView()
            } else {
                AuthenticationView()
            }
        }
        .onAppear {
            authViewModel.checkAuthenticationStatus()
        }
        .onChange(of: networkMonitor.isConnected) { isConnected in
            if !isConnected {
                showNetworkAlert = true
            }
        }
        .alert("No Internet Connection", isPresented: $showNetworkAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Please check your internet connection and try again.")
        }
    }
}

