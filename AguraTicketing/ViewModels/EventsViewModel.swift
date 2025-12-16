//
//  EventsViewModel.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//  ViewModel for managing events data and state
//

import Foundation
import Combine
import SwiftUI

/// ViewModel for events screen following MVVM pattern
class EventsViewModel: BaseViewModel {
    @Published var events: [Event] = []
    @Published var searchText = ""
    
    private let eventService = EventService.shared
    
    /// Fetches all events from the API
    func fetchEvents() {
        eventService.fetchEvents()
            .subscribe(
                viewModel: self,
                onSuccess: { [weak self] events in
                    self?.events = events
                },
                cancellables: &cancellables
            )
    }
    
    /// Searches events by query string
    /// Currently filters locally, can be extended to use API search endpoint
    /// - Parameter query: Search query string
    func searchEvents(query: String) {
        // TODO: Implement API-based search when endpoint is available
        // For now, we filter locally using filteredEvents computed property
        fetchEvents()
    }
    
    /// Filtered events based on search text
    /// Filters by title, category, or venue name
    var filteredEvents: [Event] {
        guard !searchText.isEmpty else { return events }
        
        let query = searchText.lowercased()
        return events.filter { event in
            event.title.lowercased().contains(query) ||
            event.category.lowercased().contains(query) ||
            event.venue.name.lowercased().contains(query)
        }
    }
}

