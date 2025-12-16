//
//  APIConfiguration.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//  Central configuration for API endpoints and base URLs
//

import Foundation

/// API configuration constants
/// Centralized location for all API-related configuration
struct APIConfiguration {
    /// Base URL for the API server
    static let baseURL = "https://agura-ticketing-backend.onrender.com"
    
    /// API version path
    static let apiVersion = "api"
    
    /// Complete API base URL combining base URL and version
    static var apiBaseURL: String {
        return "\(baseURL)/\(apiVersion)"
    }
    
    /// Request timeout interval in seconds
    static let timeoutInterval: TimeInterval = 30.0
}

/// Enum representing all available API endpoints
/// Provides type-safe endpoint definitions with path generation
enum APIEndpoint {
    // Authentication
    case login
    case register
    case googleAuth
    case phoneVerify
    case refreshToken
    case logout
    
    // Events
    case events
    case event(id: String)
    case eventMobile(id: String)
    case eventsNearby
    case eventsSearch
    
    // Tickets
    case tickets
    case ticket(id: String)
    case purchaseTicket
    case purchaseTicketMobile
    case upcomingTickets
    case ticketQRCode(id: String)
    case validateTicket
    
    // Venues
    case venues
    case venue(id: String)
    case nearbyVenues
    
    // Sections & Seats
    case sections(eventId: String)
    case seats(sectionId: String)
    case seatAvailability
    
    // Ticket Categories
    case ticketCategories(eventId: String)
    
    // Food & Beverage
    case menu(eventId: String)
    case orderFood
    case orders
    
    // User
    case profile
    case updateProfile
    
    // Notifications
    case notifications
    case markNotificationRead(id: String)
    
    var path: String {
        switch self {
        case .login:
            return "/auth/login"
        case .register:
            return "/auth/register"
        case .googleAuth:
            return "/auth/google"
        case .phoneVerify:
            return "/auth/phone/verify"
        case .refreshToken:
            return "/auth/refresh"
        case .logout:
            return "/auth/logout"
            
        case .events:
            return "/events?mobile_optimized=true"
        case .event(let id):
            return "/events/\(id)"
        case .eventMobile(let id):
            return "/events/\(id)/mobile"
        case .eventsNearby:
            return "/events/nearby"
        case .eventsSearch:
            return "/events/search/mobile"
            
        case .tickets:
            return "/tickets"
        case .ticket(let id):
            return "/tickets/\(id)"
        case .purchaseTicket:
            return "/tickets/purchase"
        case .purchaseTicketMobile:
            return "/tickets/purchase/mobile"
        case .upcomingTickets:
            return "/tickets/upcoming/mobile"
        case .ticketQRCode(let id):
            return "/tickets/\(id)/qr-code/mobile"
        case .validateTicket:
            return "/tickets/validate/entry"
            
        case .venues:
            return "/venues"
        case .venue(let id):
            return "/venues/\(id)"
        case .nearbyVenues:
            return "/venues/nearby"
            
        case .sections(let eventId):
            return "/events/\(eventId)/sections"
        case .seats(let sectionId):
            return "/sections/\(sectionId)/seats"
        case .seatAvailability:
            return "/seats/availability"
            
        case .ticketCategories(let eventId):
            return "/events/\(eventId)/ticket-categories"
            
        case .menu(let eventId):
            return "/events/\(eventId)/menu"
        case .orderFood:
            return "/orders"
        case .orders:
            return "/orders"
            
        case .profile:
            return "/user/profile"
        case .updateProfile:
            return "/user/profile"
            
        case .notifications:
            return "/notifications"
        case .markNotificationRead(let id):
            return "/notifications/\(id)/read"
        }
    }
    
    var url: URL? {
        return URL(string: "\(APIConfiguration.apiBaseURL)\(path)")
    }
}

