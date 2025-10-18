//
//  ListingStatus.swift
//  Findit-Ios
//
//  Status of a listing
//

import SwiftUI

enum ListingStatus: String, Codable, CaseIterable {
    case active = "ACTIVE"
    case resolved = "RESOLVED"
    case closed = "CLOSED"
    
    var displayName: String {
        switch self {
        case .active:
            return "Active"
        case .resolved:
            return "Resolved"
        case .closed:
            return "Closed"
        }
    }
    
    var color: Color {
        switch self {
        case .active:
            return AppColors.success
        case .resolved:
            return AppColors.info
        case .closed:
            return AppColors.onSurfaceVariant
        }
    }
    
    var icon: String {
        switch self {
        case .active:
            return "circle.fill"
        case .resolved:
            return "checkmark.circle.fill"
        case .closed:
            return "xmark.circle.fill"
        }
    }
}

