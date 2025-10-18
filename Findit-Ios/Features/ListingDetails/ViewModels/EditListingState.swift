//
//  EditListingState.swift
//  Findit-Ios
//
//  State for Edit Listing screen
//

import Foundation
import FirebaseFirestore

struct EditListingState {
    let originalListing: Listing
    
    var title: String
    var description: String
    var type: ListingType
    var category: Category
    var city: String
    var area: String
    var contact: String
    var tags: String
    var dateTime: Date
    var status: ListingStatus
    
    var isLoading: Bool = false
    var error: String? = nil
    var showSuccess: Bool = false
    
    // Initialize from existing listing
    init(listing: Listing) {
        self.originalListing = listing
        self.title = listing.title
        self.description = listing.description
        self.type = listing.listingType
        self.category = listing.listingCategory
        self.city = listing.city
        self.area = listing.area ?? ""
        self.contact = listing.contact
        self.tags = listing.tags.joined(separator: ", ")
        self.dateTime = listing.dateTime?.dateValue() ?? Date()
        self.status = listing.listingStatus
    }
    
    // Validation
    var isValid: Bool {
        !title.trimmingCharacters(in: .whitespaces).isEmpty &&
        !description.trimmingCharacters(in: .whitespaces).isEmpty &&
        !city.trimmingCharacters(in: .whitespaces).isEmpty &&
        !contact.trimmingCharacters(in: .whitespaces).isEmpty
    }
    
    // Check if anything changed
    var hasChanges: Bool {
        title != originalListing.title ||
        description != originalListing.description ||
        type.rawValue != originalListing.type ||
        category.rawValue != originalListing.category ||
        city != originalListing.city ||
        area != (originalListing.area ?? "") ||
        contact != originalListing.contact ||
        tags != originalListing.tags.joined(separator: ", ") ||
        status.rawValue != originalListing.status
    }
    
    // Convert to updated Listing
    func toUpdatedListing() -> Listing {
        let tagsArray = tags
            .split(separator: ",")
            .map { $0.trimmingCharacters(in: .whitespaces).lowercased() }
            .filter { !$0.isEmpty }
        
        return Listing(
            id: originalListing.id,
            userId: originalListing.userId,
            type: type.rawValue,
            title: title.trimmingCharacters(in: .whitespaces),
            description: description.trimmingCharacters(in: .whitespaces),
            category: category.rawValue,
            city: city.trimmingCharacters(in: .whitespaces),
            area: area.trimmingCharacters(in: .whitespaces).isEmpty ? nil : area.trimmingCharacters(in: .whitespaces),
            dateTime: Timestamp(date: dateTime),
            transportType: originalListing.transportType,
            tags: tagsArray,
            photoUris: originalListing.photoUris,
            contact: contact.trimmingCharacters(in: .whitespaces),
            status: status.rawValue,
            createdAt: originalListing.createdAt,
            updatedAt: Timestamp(date: Date())
        )
    }
}

