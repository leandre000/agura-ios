//
//  BaseViewModel.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//  Base ViewModel protocol following DRY and KISS principles
//

import Foundation
import Combine
import SwiftUI

/// Base protocol for all ViewModels to ensure consistent error and loading state management
protocol BaseViewModelProtocol: ObservableObject {
    var isLoading: Bool { get set }
    var errorMessage: String? { get set }
}

/// Extension to provide common Combine subscription handling
extension BaseViewModelProtocol {
    /// Generic method to handle API publisher subscriptions with consistent error handling
    /// - Parameters:
    ///   - publisher: The Combine publisher to subscribe to
    ///   - onSuccess: Closure called on successful response
    ///   - cancellables: Set to store the subscription
    func handlePublisher<T>(
        _ publisher: AnyPublisher<T, APIError>,
        onSuccess: @escaping (T) -> Void,
        cancellables: inout Set<AnyCancellable>
    ) {
        publisher
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    guard let self = self else { return }
                    self.isLoading = false
                    if case .failure(let error) = completion {
                        self.errorMessage = error.errorDescription
                    }
                },
                receiveValue: onSuccess
            )
            .store(in: &cancellables)
    }
}

/// Base class for ViewModels with common functionality
class BaseViewModel: ObservableObject, BaseViewModelProtocol {
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    var cancellables = Set<AnyCancellable>()
    
    /// Clear error message
    func clearError() {
        errorMessage = nil
    }
    
    deinit {
        cancellables.removeAll()
    }
}

