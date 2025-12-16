//
//  EventService.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import Foundation
import Combine

class EventService {
    static let shared = EventService()
    private let apiService = APIService.shared
    
    private init() {}
    
    func fetchEvents() -> AnyPublisher<[Event], APIError> {
        return apiService.request<[Event]>(endpoint: .events)
    }
    
    func fetchEventDetail(id: String) -> AnyPublisher<EventDetail, APIError> {
        return apiService.request<EventDetail>(endpoint: .eventMobile(id: id))
    }
    
    func searchEvents(query: String) -> AnyPublisher<[Event], APIError> {
        // Note: This would need query parameter support in APIService
        // For now, we'll use the events endpoint and filter client-side
        return fetchEvents()
    }
    
    func fetchNearbyEvents(latitude: Double, longitude: Double) -> AnyPublisher<[Event], APIError> {
        return apiService.request<[Event]>(endpoint: .eventsNearby)
    }
}

