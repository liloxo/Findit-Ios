//
//  AddListingViewModel.swift
//  Findit-Ios
//
//  ViewModel for Add Listing screen
//

import Foundation
import Combine

@MainActor
class AddListingViewModel: ObservableObject {
    // Singleton to persist across tab switches
    static let shared = AddListingViewModel()
    
    @Published var state = AddListingState()
    
    private let repository: ListingRepository
    private let authService = AuthService.shared
    
    private init(repository: ListingRepository? = nil) {
        self.repository = repository ?? ListingRepository()
    }
    
    // MARK: - Actions
    
    func createListing() async {
        guard state.isValid else {
            state.error = "Please fill in all required fields"
            return
        }
        
        guard let userId = authService.currentUserId else {
            state.error = "User not authenticated"
            return
        }
        
        state.isLoading = true
        state.error = nil
        
        do {
            let listing = state.toListing(userId: userId)
            try await repository.createListing(listing)
            
            state.isLoading = false
            state.showSuccess = true
            
            // Reset form after short delay
            try? await Task.sleep(nanoseconds: 1_500_000_000) // 1.5 seconds
            state.reset()
            
            // Refresh browse listings
            await BrowseViewModel.shared.refreshListings()
            
            print("✅ Listing created successfully")
        } catch {
            state.error = error.localizedDescription
            state.isLoading = false
            print("❌ Error creating listing: \(error.localizedDescription)")
        }
    }
    
    func resetForm() {
        state.reset()
    }
}

