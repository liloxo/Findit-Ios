//
//  ProfileState.swift
//  Findit-Ios
//
//  State for Profile screen
//

import Foundation

struct ProfileState {
    var userListings: [Listing] = []
    var isLoading: Bool = false
    var error: String? = nil
    
    // Computed properties
    var activeListings: [Listing] {
        userListings.filter { $0.status == ListingStatus.active.rawValue }
    }
    
    var resolvedListings: [Listing] {
        userListings.filter { $0.status == ListingStatus.resolved.rawValue }
    }
    
    var closedListings: [Listing] {
        userListings.filter { $0.status == ListingStatus.closed.rawValue }
    }
}

