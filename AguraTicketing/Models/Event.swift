//
//  Event.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import Foundation

struct Event: Codable, Identifiable {
    let id: String
    let title: String
    let description: String?
    let category: String
    let startDate: String
    let endDate: String
    let venue: Venue
    let imageUrl: String?
    let status: String
    let createdAt: String
    
    var formattedStartDate: String {
        return formatDate(startDate)
    }
    
    var formattedEndDate: String {
        return formatDate(endDate)
    }
    
    private func formatDate(_ dateString: String) -> String {
        // Try ISO8601 first with fractional seconds
        let isoFormatter = ISO8601DateFormatter()
        isoFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        if let date = isoFormatter.date(from: dateString) {
            return formatDateForDisplay(date)
        }
        
        // Try ISO8601 without fractional seconds
        isoFormatter.formatOptions = [.withInternetDateTime]
        if let date = isoFormatter.date(from: dateString) {
            return formatDateForDisplay(date)
        }
        
        // Try custom formats
        let customFormats = [
            "yyyy-MM-dd'T'HH:mm:ss.SSSSSS'Z'",
            "yyyy-MM-dd'T'HH:mm:ss'Z'",
            "yyyy-MM-dd HH:mm:ss"
        ]
        
        for format in customFormats {
            let formatter = DateFormatter()
            formatter.dateFormat = format
            formatter.timeZone = TimeZone(secondsFromGMT: 0)
            formatter.locale = Locale(identifier: "en_US_POSIX")
            if let date = formatter.date(from: dateString) {
                return formatDateForDisplay(date)
            }
        }
        
        return dateString
    }
    
    private func formatDateForDisplay(_ date: Date) -> String {
        let displayFormatter = DateFormatter()
        displayFormatter.dateStyle = .medium
        displayFormatter.timeStyle = .short
        displayFormatter.locale = Locale.current
        return displayFormatter.string(from: date)
    }
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case description
        case category
        case startDate = "start_date"
        case endDate = "end_date"
        case venue
        case imageUrl = "image_url"
        case status
        case createdAt = "created_at"
    }
}

struct Venue: Codable, Identifiable {
    let id: String
    let name: String
    let address: String
    let city: String
    let country: String
    let latitude: Double?
    let longitude: Double?
    let capacity: Int?
    let imageUrl: String?
    
    var fullAddress: String {
        return "\(address), \(city), \(country)"
    }
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case address
        case city
        case country
        case latitude
        case longitude
        case capacity
        case imageUrl = "image_url"
    }
}

struct EventDetail: Codable {
    let event: Event
    let sections: [Section]?
    let ticketCategories: [TicketCategory]?
    let menu: [MenuItem]?
}

