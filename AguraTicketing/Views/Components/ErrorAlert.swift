//
//  ErrorAlert.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import SwiftUI

struct ErrorAlert: ViewModifier {
    @Binding var error: APIError?
    let onDismiss: (() -> Void)?
    
    func body(content: Content) -> some View {
        content
            .alert("Error", isPresented: .constant(error != nil)) {
                Button("OK") {
                    onDismiss?()
                    error = nil
                }
                if let recovery = error?.recoverySuggestion {
                    Button("Retry") {
                        onDismiss?()
                        error = nil
                    }
                }
            } message: {
                if let error = error {
                    VStack(alignment: .leading, spacing: 8) {
                        Text(error.errorDescription ?? "An error occurred")
                        if let recovery = error.recoverySuggestion {
                            Text(recovery)
                                .font(.caption)
                        }
                    }
                }
            }
    }
}

extension View {
    func errorAlert(error: Binding<APIError?>, onDismiss: (() -> Void)? = nil) -> some View {
        self.modifier(ErrorAlert(error: error, onDismiss: onDismiss))
    }
}

