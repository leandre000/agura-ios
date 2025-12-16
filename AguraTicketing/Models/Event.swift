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
        // Try multiple date formats
        let formatters = [
            ISO8601DateFormatter(),
            {
                let f = DateFormatter()
                f.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSSSS'Z'"
                f.timeZone = TimeZone(secondsFromGMT: 0)
                return f
            }(),
            {
                let f = DateFormatter()
                f.dateFormat = "yyyy-MM-dd'T'HH:mm:ss'Z'"
                f.timeZone = TimeZone(secondsFromGMT: 0)
                return f
            }()
        ]
        
        for formatter in formatters {
            if let date = (formatter as? ISO8601DateFormatter)?.date(from: dateString) ?? 
                          (formatter as? DateFormatter)?.date(from: dateString) {
                let displayFormatter = DateFormatter()
                displayFormatter.dateStyle = .medium
                displayFormatter.timeStyle = .short
                displayFormatter.locale = Locale(identifier: "en_US_POSIX")
                return displayFormatter.string(from: date)
            }
        }
        return dateString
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

