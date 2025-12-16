//
//  ErrorHandler.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import Foundation
import SwiftUI

class ErrorHandler: ObservableObject {
    @Published var currentError: APIError?
    @Published var errorMessage: String?
    
    func handle(_ error: APIError) {
        currentError = error
        errorMessage = error.errorDescription
        
        // Auto-dismiss after 5 seconds
        DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
            self.clearError()
        }
    }
    
    func clearError() {
        currentError = nil
        errorMessage = nil
    }
}

extension View {
    func errorAlert(errorHandler: ErrorHandler) -> some View {
        self.alert("Error", isPresented: .constant(errorHandler.currentError != nil)) {
            Button("OK") {
                errorHandler.clearError()
            }
        } message: {
            if let message = errorHandler.errorMessage {
                Text(message)
            }
        }
    }
}

