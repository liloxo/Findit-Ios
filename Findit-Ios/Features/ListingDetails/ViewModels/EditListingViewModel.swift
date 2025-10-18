//
//  EditListingViewModel.swift
//  Findit-Ios
//
//  ViewModel for Edit Listing screen
//

import Foundation
import Combine

@MainActor
class EditListingViewModel: ObservableObject {
    @Published var state: EditListingState
    
    private let repository: ListingRepository
    
    init(listing: Listing, repository: ListingRepository? = nil) {
        self.state = EditListingState(listing: listing)
        self.repository = repository ?? ListingRepository()
    }
    
    // MARK: - Actions
    
    func updateListing() async -> Bool {
        guard state.isValid else {
            state.error = "Please fill in all required fields"
            return false
        }
        
        guard state.hasChanges else {
            state.error = "No changes to save"
            return false
        }
        
        state.isLoading = true
        state.error = nil
        
        do {
            let updatedListing = state.toUpdatedListing()
            try await repository.updateListing(updatedListing)
            
            state.isLoading = false
            state.showSuccess = true
            
            // Refresh other screens
            await BrowseViewModel.shared.refreshListings()
            await ProfileViewModel.shared.refreshListings()
            
            print("✅ Listing updated successfully")
            
            // Delay to show success message
            try? await Task.sleep(nanoseconds: 500_000_000) // 0.5 seconds
            
            return true
        } catch {
            state.error = error.localizedDescription
            state.isLoading = false
            print("❌ Error updating listing: \(error.localizedDescription)")
            return false
        }
    }
    
    func resetChanges() {
        state = EditListingState(listing: state.originalListing)
    }
}

