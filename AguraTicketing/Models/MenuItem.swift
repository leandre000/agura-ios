//
//  MenuItem.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import Foundation

struct MenuItem: Codable, Identifiable {
    let id: String
    let eventId: String
    let name: String
    let description: String?
    let price: Double
    let category: String
    let imageUrl: String?
    let available: Bool
    let stock: Int?
    
    enum CodingKeys: String, CodingKey {
        case id
        case eventId = "event_id"
        case name
        case description
        case price
        case category
        case imageUrl = "image_url"
        case available
        case stock
    }
}

struct FoodOrder: Codable, Identifiable {
    let id: String
    let eventId: String
    let userId: String
    let items: [OrderItem]
    let totalPrice: Double
    let status: OrderStatus
    let orderDate: String
    let deliveryLocation: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case eventId = "event_id"
        case userId = "user_id"
        case items
        case totalPrice = "total_price"
        case status
        case orderDate = "order_date"
        case deliveryLocation = "delivery_location"
    }
}

struct OrderItem: Codable, Identifiable {
    let id: String
    let menuItemId: String
    let menuItem: MenuItem
    let quantity: Int
    let price: Double
    
    enum CodingKeys: String, CodingKey {
        case id
        case menuItemId = "menu_item_id"
        case menuItem = "menu_item"
        case quantity
        case price
    }
}

enum OrderStatus: String, Codable {
    case pending = "pending"
    case confirmed = "confirmed"
    case preparing = "preparing"
    case ready = "ready"
    case delivered = "delivered"
    case cancelled = "cancelled"
}

struct CreateOrderRequest: Codable {
    let eventId: String
    let items: [OrderItemRequest]
    let deliveryLocation: String?
    
    enum CodingKeys: String, CodingKey {
        case eventId = "event_id"
        case items
        case deliveryLocation = "delivery_location"
    }
}

struct OrderItemRequest: Codable {
    let menuItemId: String
    let quantity: Int
    
    enum CodingKeys: String, CodingKey {
        case menuItemId = "menu_item_id"
        case quantity
    }
}

