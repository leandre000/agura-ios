//
//  Notification.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import Foundation

struct AppNotification: Codable, Identifiable {
    let id: String
    let userId: String
    let title: String
    let message: String
    let type: NotificationType
    let isRead: Bool
    let createdAt: String
    let relatedId: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case userId = "user_id"
        case title
        case message
        case type
        case isRead = "is_read"
        case createdAt = "created_at"
        case relatedId = "related_id"
    }
}

enum NotificationType: String, Codable {
    case event = "event"
    case ticket = "ticket"
    case order = "order"
    case payment = "payment"
    case general = "general"
}

