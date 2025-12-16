//
//  CombineExtensions.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//  Reusable Combine extensions following DRY principle
//

import Foundation
import Combine

extension Publisher {
    /// Standard error handling for API responses
    /// Automatically handles loading state and error messages
    func handleLoadingAndError<ViewModel: BaseViewModelProtocol>(
        viewModel: ViewModel
    ) -> AnyPublisher<Output, Failure> {
        return self
            .handleEvents(
                receiveSubscription: { _ in
                    DispatchQueue.main.async {
                        viewModel.isLoading = true
                        viewModel.errorMessage = nil
                    }
                },
                receiveCompletion: { completion in
                    DispatchQueue.main.async {
                        viewModel.isLoading = false
                        if case .failure(let error) = completion,
                           let apiError = error as? APIError {
                            viewModel.errorMessage = apiError.errorDescription
                        }
                    }
                }
            )
            .eraseToAnyPublisher()
    }
}

extension AnyPublisher where Failure == APIError {
    /// Convenience method to subscribe with automatic error handling
    func subscribe<T: BaseViewModelProtocol>(
        viewModel: T,
        onSuccess: @escaping (Output) -> Void,
        cancellables: inout Set<AnyCancellable>
    ) {
        self
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        viewModel.errorMessage = error.errorDescription
                    }
                },
                receiveValue: onSuccess
            )
            .store(in: &cancellables)
    }
}

