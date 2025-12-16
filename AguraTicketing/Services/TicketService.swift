//
//  TicketService.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import Foundation
import Combine

class TicketService {
    static let shared = TicketService()
    private let apiService = APIService.shared
    
    private init() {}
    
    func fetchTickets() -> AnyPublisher<[Ticket], APIError> {
        return apiService.request<[Ticket]>(endpoint: .upcomingTickets)
    }
    
    func fetchTicket(id: String) -> AnyPublisher<Ticket, APIError> {
        return apiService.request<Ticket>(endpoint: .ticket(id: id))
    }
    
    func purchaseTicket(_ request: PurchaseTicketRequest) -> AnyPublisher<Ticket, APIError> {
        return apiService.request(endpoint: .purchaseTicketMobile, method: .post, body: request)
    }
    
    func fetchTicketQRCode(id: String) -> AnyPublisher<String, APIError> {
        struct QRCodeResponse: Codable {
            let qrCode: String
        }
        return apiService.request<QRCodeResponse>(endpoint: .ticketQRCode(id: id))
            .map { $0.qrCode }
            .eraseToAnyPublisher()
    }
    
    func validateTicket(ticketId: String) -> AnyPublisher<Bool, APIError> {
        struct ValidateRequest: Codable {
            let ticketId: String
        }
        struct ValidateResponse: Codable {
            let valid: Bool
        }
        return apiService.request<ValidateResponse>(
            endpoint: .validateTicket,
            method: .post,
            body: ValidateRequest(ticketId: ticketId)
        )
        .map { $0.valid }
        .eraseToAnyPublisher()
    }
}

