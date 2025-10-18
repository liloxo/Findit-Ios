//
//  TabItem.swift
//  Findit-Ios
//
//  Tab bar items enum
//

import SwiftUI

enum TabItem: Int, CaseIterable {
    case browse
    case addListing
    case profile
    
    var title: String {
        switch self {
        case .browse:
            return "Browse"
        case .addListing:
            return "Add"
        case .profile:
            return "Profile"
        }
    }
    
    var icon: String {
        switch self {
        case .browse:
            return "magnifyingglass"
        case .addListing:
            return "plus.circle.fill"
        case .profile:
            return "person.circle"
        }
    }
    
    var selectedIcon: String {
        switch self {
        case .browse:
            return "magnifyingglass"
        case .addListing:
            return "plus.circle.fill"
        case .profile:
            return "person.circle.fill"
        }
    }
}

