//
//  Seat.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import Foundation

struct Section: Codable, Identifiable {
    let id: String
    let eventId: String
    let name: String
    let description: String?
    let capacity: Int
    let price: Double?
    let seatMap: SeatMap?
    
    enum CodingKeys: String, CodingKey {
        case id
        case eventId = "event_id"
        case name
        case description
        case capacity
        case price
        case seatMap = "seat_map"
    }
}

struct SeatMap: Codable {
    let rows: [SeatRow]
    let totalRows: Int
    let seatsPerRow: Int
    
    enum CodingKeys: String, CodingKey {
        case rows
        case totalRows = "total_rows"
        case seatsPerRow = "seats_per_row"
    }
}

struct SeatRow: Codable, Identifiable {
    let id: String
    let rowLabel: String
    let seats: [Seat]
    
    enum CodingKeys: String, CodingKey {
        case id
        case rowLabel = "row_label"
        case seats
    }
}

struct Seat: Codable, Identifiable {
    let id: String
    let sectionId: String
    let rowLabel: String
    let seatNumber: String
    let status: SeatStatus
    let price: Double?
    
    var displayLabel: String {
        return "\(rowLabel)\(seatNumber)"
    }
    
    enum CodingKeys: String, CodingKey {
        case id
        case sectionId = "section_id"
        case rowLabel = "row_label"
        case seatNumber = "seat_number"
        case status
        case price
    }
}

enum SeatStatus: String, Codable {
    case available = "available"
    case reserved = "reserved"
    case sold = "sold"
    case unavailable = "unavailable"
}

