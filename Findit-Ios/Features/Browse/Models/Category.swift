//
//  Category.swift
//  Findit-Ios
//
//  Categories for lost and found items (matches Android Categories)
//

import SwiftUI

enum Category: String, Codable, CaseIterable {
    case phone = "Phone"
    case wallet = "Wallet"
    case keys = "Keys"
    case bag = "Bag"
    case backpack = "Backpack"
    case watch = "Watch"
    case glasses = "Glasses"
    case jewelry = "Jewelry"
    case idCard = "ID Card"
    case book = "Book"
    case accessories = "Accessories"
    case other = "Other"
    
    var displayName: String {
        return self.rawValue
    }
    
    var icon: String {
        switch self {
        case .phone:
            return "iphone"
        case .wallet:
            return "creditcard"
        case .keys:
            return "key"
        case .bag:
            return "bag"
        case .backpack:
            return "backpack"
        case .watch:
            return "applewatch"
        case .glasses:
            return "eyeglasses"
        case .jewelry:
            return "sparkles"
        case .idCard:
            return "person.text.rectangle"
        case .book:
            return "book"
        case .accessories:
            return "tag"
        case .other:
            return "questionmark.circle"
        }
    }
    
    var color: Color {
        switch self {
        case .phone:
            return Color(hex: "2196F3")
        case .wallet:
            return Color(hex: "4CAF50")
        case .keys:
            return Color(hex: "607D8B")
        case .bag:
            return Color(hex: "795548")
        case .backpack:
            return Color(hex: "FF5722")
        case .watch:
            return Color(hex: "009688")
        case .glasses:
            return Color(hex: "9C27B0")
        case .jewelry:
            return Color(hex: "E91E63")
        case .idCard:
            return Color(hex: "FF9800")
        case .book:
            return Color(hex: "3F51B5")
        case .accessories:
            return Color(hex: "00BCD4")
        case .other:
            return AppColors.onSurfaceVariant
        }
    }
}

