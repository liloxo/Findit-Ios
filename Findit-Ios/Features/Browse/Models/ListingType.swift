//
//  ListingType.swift
//  Findit-Ios
//
//  Type of listing: Lost or Found
//

import SwiftUI

enum ListingType: String, Codable, CaseIterable {
    case lost = "LOST"
    case found = "FOUND"
    
    var displayName: String {
        switch self {
        case .lost:
            return "Lost"
        case .found:
            return "Found"
        }
    }
    
    var color: Color {
        switch self {
        case .lost:
            return AppColors.error
        case .found:
            return AppColors.success
        }
    }
    
    var icon: String {
        switch self {
        case .lost:
            return "exclamationmark.circle"
        case .found:
            return "checkmark.circle"
        }
    }
}

