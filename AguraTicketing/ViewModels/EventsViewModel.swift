//
//  EventsViewModel.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import Foundation
import Combine
import SwiftUI

class EventsViewModel: ObservableObject {
    @Published var events: [Event] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var searchText = ""
    
    private let apiService = APIService.shared
    private var cancellables = Set<AnyCancellable>()
    
    func fetchEvents() {
        isLoading = true
        errorMessage = nil
        
        apiService.request<[Event]>(endpoint: .events)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    self?.isLoading = false
                    if case .failure(let error) = completion {
                        self?.errorMessage = error.errorDescription
                    }
                },
                receiveValue: { [weak self] events in
                    self?.events = events
                }
            )
            .store(in: &cancellables)
    }
    
    func searchEvents(query: String) {
        isLoading = true
        errorMessage = nil
        
        // Note: This would need to be implemented with query parameters
        // For now, we'll filter locally
        fetchEvents()
    }
    
    var filteredEvents: [Event] {
        if searchText.isEmpty {
            return events
        }
        return events.filter { event in
            event.title.localizedCaseInsensitiveContains(searchText) ||
            event.category.localizedCaseInsensitiveContains(searchText) ||
            event.venue.name.localizedCaseInsensitiveContains(searchText)
        }
    }
}

