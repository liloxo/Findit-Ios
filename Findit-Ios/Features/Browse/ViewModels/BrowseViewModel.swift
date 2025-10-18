//
//  BrowseViewModel.swift
//  Findit-Ios
//
//  ViewModel for Browse screen - handles business logic and state
//

import Foundation
import Combine

@MainActor
class BrowseViewModel: ObservableObject {
    // Singleton to persist across tab switches
    static let shared = BrowseViewModel()
    
    // Published state (like StateFlow in Kotlin)
    @Published var state = BrowseState()
    
    private let repository: ListingRepository
    
    private init(repository: ListingRepository? = nil) {
        self.repository = repository ?? ListingRepository()
    }
    
    // MARK: - Actions
    
    func loadListings() async {
        state.isLoading = true
        state.error = nil
        
        do {
            // Fetch from Firebase with type/category filters (server-side)
            let listings = try await repository.fetchListings(
                type: state.selectedType,
                category: state.selectedCategory
            )
            state.listings = listings
            applySearchFilter()
            state.isLoading = false
        } catch {
            state.error = error.localizedDescription
            state.isLoading = false
            print("❌ Error loading listings: \(error.localizedDescription)")
        }
    }
    
    func searchListings(query: String) {
        state.searchQuery = query
        applySearchFilter()
    }
    
    func filterByType(_ type: ListingType?) {
        if state.selectedType == type {
            state.selectedType = nil
        } else {
            state.selectedType = type
            state.selectedCategory = nil
        }
        // Reload from Firebase with new filter
        Task {
            await loadListings()
        }
    }
    
    func filterByCategory(_ category: Category?) {
        if state.selectedCategory == category {
            state.selectedCategory = nil
        } else {
            state.selectedCategory = category
            state.selectedType = nil
        }
        // Reload from Firebase with new filter
        Task {
            await loadListings()
        }
    }
    
    func clearFilters() {
        state.selectedType = nil
        state.selectedCategory = nil
        state.searchQuery = ""
        // Reload from Firebase without filters
        Task {
            await loadListings()
        }
    }
    
    func refreshListings() async {
        await loadListings()
    }
    
    // MARK: - Private Methods
    
    private func applySearchFilter() {
        var filtered = state.listings
        
        // Apply search filter (client-side only)
        if !state.searchQuery.isEmpty {
            filtered = filtered.filter { listing in
                listing.title.localizedCaseInsensitiveContains(state.searchQuery) ||
                listing.description.localizedCaseInsensitiveContains(state.searchQuery) ||
                listing.city.localizedCaseInsensitiveContains(state.searchQuery)
            }
        }
        
        state.filteredListings = filtered
    }
}

