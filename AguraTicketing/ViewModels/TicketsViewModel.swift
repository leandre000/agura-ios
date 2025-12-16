//
//  TicketsViewModel.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import Foundation
import Combine
import SwiftUI

class TicketsViewModel: ObservableObject {
    @Published var tickets: [Ticket] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let apiService = APIService.shared
    private var cancellables = Set<AnyCancellable>()
    
    func fetchTickets() {
        isLoading = true
        errorMessage = nil
        
        apiService.request<[Ticket]>(endpoint: .upcomingTickets)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    self?.isLoading = false
                    if case .failure(let error) = completion {
                        self?.errorMessage = error.errorDescription
                    }
                },
                receiveValue: { [weak self] tickets in
                    self?.tickets = tickets
                }
            )
            .store(in: &cancellables)
    }
    
    func purchaseTicket(_ request: PurchaseTicketRequest) -> AnyPublisher<Ticket, APIError> {
        return apiService.request(endpoint: .purchaseTicketMobile, method: .post, body: request)
            .receive(on: DispatchQueue.main)
            .handleEvents(receiveOutput: { [weak self] _ in
                self?.fetchTickets()
            })
            .eraseToAnyPublisher()
    }
}

