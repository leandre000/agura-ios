//
//  ViewHelpers.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//  Reusable view modifiers and helpers following DRY principle
//

import SwiftUI

// MARK: - Loading State Modifier

extension View {
    /// Shows a loading overlay when isLoading is true
    func loadingOverlay(isLoading: Bool) -> some View {
        self.overlay(
            Group {
                if isLoading {
                    ZStack {
                        Color.black.opacity(0.3)
                            .ignoresSafeArea()
                        ProgressView()
                            .scaleEffect(1.5)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(Theme.CornerRadius.medium)
                    }
                }
            }
        )
    }
}

// MARK: - Error Alert Modifier

extension View {
    /// Shows an error alert with retry option
    /// - Parameters:
    ///   - errorMessage: Optional error message to display
    ///   - onRetry: Optional retry action
    func errorAlert(
        errorMessage: Binding<String?>,
        onRetry: (() -> Void)? = nil
    ) -> some View {
        self.alert("Error", isPresented: .constant(errorMessage.wrappedValue != nil)) {
            Button("OK") {
                errorMessage.wrappedValue = nil
            }
            if let onRetry = onRetry {
                Button("Retry") {
                    errorMessage.wrappedValue = nil
                    onRetry()
                }
            }
        } message: {
            if let message = errorMessage.wrappedValue {
                Text(message)
            }
        }
    }
}

// MARK: - Empty State View

struct EmptyStateView: View {
    let icon: String
    let title: String
    let message: String
    
    var body: some View {
        VStack(spacing: Theme.Spacing.lg) {
            ZStack {
                Circle()
                    .fill(Theme.primaryColor.opacity(0.1))
                    .frame(width: 120, height: 120)
                
                Image(systemName: icon)
                    .font(.system(size: 50))
                    .foregroundColor(Theme.primaryColor)
            }
            
            Text(title)
                .font(Theme.Typography.title2)
                .foregroundColor(Theme.textPrimary)
            
            Text(message)
                .font(Theme.Typography.subheadline)
                .foregroundColor(Theme.textSecondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(Theme.Spacing.xl)
    }
}

// MARK: - Loading State View

struct LoadingStateView: View {
    var body: some View {
        ProgressView()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .scaleEffect(1.2)
    }
}

