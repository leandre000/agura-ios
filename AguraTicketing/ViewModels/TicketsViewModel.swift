//
//  TicketsViewModel.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//  ViewModel for managing tickets data and state
//

import Foundation
import Combine
import SwiftUI

/// ViewModel for tickets screen following MVVM pattern
class TicketsViewModel: BaseViewModel {
    @Published var tickets: [Ticket] = []
    
    private let ticketService = TicketService.shared
    
    /// Fetches user's upcoming tickets from the API
    func fetchTickets() {
        ticketService.fetchTickets()
            .subscribe(
                viewModel: self,
                onSuccess: { [weak self] tickets in
                    self?.tickets = tickets
                },
                cancellables: &cancellables
            )
    }
    
    /// Purchases a ticket and automatically refreshes the tickets list
    /// - Parameter request: Ticket purchase request with event, category, quantity, etc.
    /// - Returns: Publisher that emits the purchased ticket
    func purchaseTicket(_ request: PurchaseTicketRequest) -> AnyPublisher<Ticket, APIError> {
        return ticketService.purchaseTicket(request)
            .receive(on: DispatchQueue.main)
            .handleEvents(receiveOutput: { [weak self] _ in
                // Automatically refresh tickets after successful purchase
                self?.fetchTickets()
            })
            .eraseToAnyPublisher()
    }
}

