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
    
    // Splash/Loading/Onboarding states
    @State private var showSplash = true
    @State private var showLoading = false
    @State private var showOnboarding = false
    @State private var loadingProgress: Double = 0.0
    @State private var hasSeenOnboarding = false
    @State private var initialAuthMode: Bool = true // true = login, false = signup
    
    var body: some View {
        ZStack {
            if authViewModel.isAuthenticated {
                MainTabView()
            } else {
                if showSplash {
                    SplashScreenView()
                        .transition(.opacity)
                } else if showLoading {
                    LoadingView(progress: $loadingProgress)
                        .transition(.opacity)
                } else if showOnboarding && !hasSeenOnboarding {
                    OnboardingView(
                        showLogin: Binding(
                            get: { false },
                            set: { 
                                if $0 { 
                                    withAnimation {
                                        initialAuthMode = true
                                        showOnboarding = false
                                        hasSeenOnboarding = true
                                    }
                                }
                            }
                        ),
                        showSignUp: Binding(
                            get: { false },
                            set: { 
                                if $0 { 
                                    withAnimation {
                                        initialAuthMode = false
                                        showOnboarding = false
                                        hasSeenOnboarding = true
                                    }
                                }
                            }
                        )
                    )
                    .transition(.opacity)
                } else {
                    AuthenticationView(initialMode: initialAuthMode)
                        .transition(.opacity)
                }
            }
        }
        .onAppear {
            authViewModel.checkAuthenticationStatus()
            checkOnboardingStatus()
            startSplashSequence()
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
    
    private func checkOnboardingStatus() {
        hasSeenOnboarding = UserDefaults.standard.bool(forKey: "hasSeenOnboarding")
    }
    
    private func startSplashSequence() {
        // Show splash for 1.5 seconds
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            withAnimation(.easeInOut(duration: 0.5)) {
                showSplash = false
                showLoading = true
            }
            
            // Simulate loading progress
            simulateLoading()
        }
    }
    
    private func simulateLoading() {
        let duration: TimeInterval = 2.0
        let steps = 20
        let increment = 1.0 / Double(steps)
        let interval = duration / Double(steps)
        
        var currentStep = 0
        Timer.scheduledTimer(withTimeInterval: interval, repeats: true) { timer in
            currentStep += 1
            loadingProgress = min(Double(currentStep) * increment, 1.0)
            
            if currentStep >= steps {
                timer.invalidate()
                
                // After loading, show onboarding if not seen, otherwise go to auth
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    withAnimation(.easeInOut(duration: 0.5)) {
                        showLoading = false
                        if !hasSeenOnboarding {
                            showOnboarding = true
                        }
                    }
                }
            }
        }
    }
}

