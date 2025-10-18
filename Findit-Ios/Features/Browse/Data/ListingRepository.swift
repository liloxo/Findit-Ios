//
//  ListingRepository.swift
//  Findit-Ios
//
//  Repository for listing data operations
//

import Foundation

class ListingRepository {
    private let firestoreService = FirestoreService.shared
    
    // Fetch listings with optional filters
    func fetchListings(type: ListingType? = nil, category: Category? = nil) async throws -> [Listing] {
        return try await firestoreService.fetchListings(
            type: type?.rawValue,
            category: category?.rawValue
        )
    }
    
    // Fetch single listing
    func fetchListing(id: String) async throws -> Listing? {
        return try await firestoreService.fetchListing(id: id)
    }
    
    // Create new listing
    func createListing(_ listing: Listing) async throws {
        try await firestoreService.createListing(listing)
    }
    
    // Update listing
    func updateListing(_ listing: Listing) async throws {
        try await firestoreService.updateListing(listing)
    }
    
    // Delete listing
    func deleteListing(id: String) async throws {
        try await firestoreService.deleteListing(id: id)
    }
    
    // Fetch user's listings
    func fetchUserListings(userId: String) async throws -> [Listing] {
        return try await firestoreService.fetchUserListings(userId: userId)
    }
}

