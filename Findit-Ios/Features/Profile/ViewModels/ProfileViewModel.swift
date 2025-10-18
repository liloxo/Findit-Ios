//
//  ProfileViewModel.swift
//  Findit-Ios
//
//  ViewModel for Profile screen
//

import Foundation
import Combine
import FirebaseFirestore

@MainActor
class ProfileViewModel: ObservableObject {
    // Singleton to persist across tab switches
    static let shared = ProfileViewModel()
    
    @Published var state = ProfileState()
    
    private let repository: ListingRepository
    private let authService = AuthService.shared
    
    private init(repository: ListingRepository? = nil) {
        self.repository = repository ?? ListingRepository()
    }
    
    // MARK: - Actions
    
    func loadUserListings() async {
        guard let userId = authService.currentUserId else {
            state.error = "User not authenticated"
            return
        }
        
        state.isLoading = true
        state.error = nil
        
        do {
            let listings = try await repository.fetchUserListings(userId: userId)
            state.userListings = listings
            state.isLoading = false
            print("✅ Loaded \(listings.count) user listings")
        } catch {
            state.error = error.localizedDescription
            state.isLoading = false
            print("❌ Error loading user listings: \(error.localizedDescription)")
        }
    }
    
    func refreshListings() async {
        await loadUserListings()
    }
    
    func deleteListing(id: String) async {
        state.isLoading = true
        state.error = nil
        
        do {
            try await repository.deleteListing(id: id)
            state.userListings.removeAll { $0.id == id }
            state.isLoading = false
            
            // Refresh browse screen
            await BrowseViewModel.shared.refreshListings()
            
            print("✅ Listing deleted successfully")
        } catch {
            state.error = error.localizedDescription
            state.isLoading = false
            print("❌ Error deleting listing: \(error.localizedDescription)")
        }
    }
    
    func updateListingStatus(id: String, newStatus: ListingStatus) async {
        state.isLoading = true
        state.error = nil
        
        do {
            // Find the listing
            guard let listing = state.userListings.first(where: { $0.id == id }) else {
                state.error = "Listing not found"
                state.isLoading = false
                return
            }
            
            // Create updated listing
            let updatedListing = Listing(
                id: listing.id,
                userId: listing.userId,
                type: listing.type,
                title: listing.title,
                description: listing.description,
                category: listing.category,
                city: listing.city,
                area: listing.area,
                dateTime: listing.dateTime,
                transportType: listing.transportType,
                tags: listing.tags,
                photoUris: listing.photoUris,
                contact: listing.contact,
                status: newStatus.rawValue,
                createdAt: listing.createdAt,
                updatedAt: FirebaseFirestore.Timestamp(date: Date())
            )
            
            try await repository.updateListing(updatedListing)
            
            // Update local state
            if let index = state.userListings.firstIndex(where: { $0.id == id }) {
                state.userListings[index] = updatedListing
            }
            
            state.isLoading = false
            
            // Refresh browse screen
            await BrowseViewModel.shared.refreshListings()
            
            print("✅ Listing status updated to \(newStatus.displayName)")
        } catch {
            state.error = error.localizedDescription
            state.isLoading = false
            print("❌ Error updating listing status: \(error.localizedDescription)")
        }
    }
}

