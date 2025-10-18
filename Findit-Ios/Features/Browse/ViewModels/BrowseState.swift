//
//  BrowseState.swift
//  Findit-Ios
//
//  State for Browse screen
//

import Foundation

struct BrowseState {
    var listings: [Listing] = []
    var filteredListings: [Listing] = []
    var isLoading: Bool = false
    var error: String? = nil
    var searchQuery: String = ""
    var selectedType: ListingType? = nil
    var selectedCategory: Category? = nil
}

