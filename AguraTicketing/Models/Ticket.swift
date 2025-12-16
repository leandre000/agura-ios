//
//  Ticket.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import Foundation

struct Ticket: Codable, Identifiable {
    let id: String
    let eventId: String
    let event: Event
    let userId: String
    let ticketCategoryId: String
    let ticketCategory: TicketCategory
    let seatId: String?
    let seat: Seat?
    let quantity: Int
    let totalPrice: Double
    let status: String
    let qrCode: String?
    let purchaseDate: String
    let ticketNames: [TicketName]?
    
    var formattedPurchaseDate: String {
        let formatter = ISO8601DateFormatter()
        if let date = formatter.date(from: purchaseDate) {
            let displayFormatter = DateFormatter()
            displayFormatter.dateStyle = .medium
            displayFormatter.timeStyle = .short
            return displayFormatter.string(from: date)
        }
        return purchaseDate
    }
    
    enum CodingKeys: String, CodingKey {
        case id
        case eventId = "event_id"
        case event
        case userId = "user_id"
        case ticketCategoryId = "ticket_category_id"
        case ticketCategory = "ticket_category"
        case seatId = "seat_id"
        case seat
        case quantity
        case totalPrice = "total_price"
        case status
        case qrCode = "qr_code"
        case purchaseDate = "purchase_date"
        case ticketNames = "ticket_names"
    }
}

struct TicketCategory: Codable, Identifiable {
    let id: String
    let eventId: String
    let name: String
    let description: String?
    let price: Double
    let availableQuantity: Int
    let maxQuantityPerPurchase: Int
    
    enum CodingKeys: String, CodingKey {
        case id
        case eventId = "event_id"
        case name
        case description
        case price
        case availableQuantity = "available_quantity"
        case maxQuantityPerPurchase = "max_quantity_per_purchase"
    }
}

struct TicketName: Codable, Identifiable {
    let id: String
    let ticketId: String
    let name: String
    let qrCode: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case ticketId = "ticket_id"
        case name
        case qrCode = "qr_code"
    }
}

struct PurchaseTicketRequest: Codable {
    let eventId: String
    let ticketCategoryId: String
    let quantity: Int
    let seatIds: [String]?
    let ticketNames: [String]?
    let paymentMethod: String
    let paymentDetails: PaymentDetails?
}

struct PaymentDetails: Codable {
    let mobileMoneyNumber: String?
    let cardNumber: String?
    let cardExpiry: String?
    let cardCVV: String?
    let bankAccount: String?
    
    enum CodingKeys: String, CodingKey {
        case mobileMoneyNumber = "mobile_money_number"
        case cardNumber = "card_number"
        case cardExpiry = "card_expiry"
        case cardCVV = "card_cvv"
        case bankAccount = "bank_account"
    }
}

