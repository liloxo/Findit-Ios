//
//  AddListingState.swift
//  Findit-Ios
//
//  State for Add Listing screen
//

import Foundation
import FirebaseFirestore

struct AddListingState {
    var title: String = ""
    var description: String = ""
    var type: ListingType = .lost
    var category: Category = .other
    var city: String = ""
    var area: String = ""
    var contact: String = ""
    var tags: String = ""  // Comma-separated tags
    var dateTime: Date = Date()
    
    var isLoading: Bool = false
    var error: String? = nil
    var showSuccess: Bool = false
    
    // Validation
    var isValid: Bool {
        !title.trimmingCharacters(in: .whitespaces).isEmpty &&
        !description.trimmingCharacters(in: .whitespaces).isEmpty &&
        !city.trimmingCharacters(in: .whitespaces).isEmpty &&
        !contact.trimmingCharacters(in: .whitespaces).isEmpty
    }
    
    // Convert to Listing model
    func toListing(userId: String) -> Listing {
        let tagsArray = tags
            .split(separator: ",")
            .map { $0.trimmingCharacters(in: .whitespaces).lowercased() }
            .filter { !$0.isEmpty }
        
        let timestamp = Timestamp(date: Date())
        
        return Listing(
            id: UUID().uuidString,
            userId: userId,
            type: type.rawValue,
            title: title.trimmingCharacters(in: .whitespaces),
            description: description.trimmingCharacters(in: .whitespaces),
            category: category.rawValue,
            city: city.trimmingCharacters(in: .whitespaces),
            area: area.trimmingCharacters(in: .whitespaces).isEmpty ? nil : area.trimmingCharacters(in: .whitespaces),
            dateTime: Timestamp(date: dateTime),
            transportType: nil,
            tags: tagsArray,
            photoUris: [],
            contact: contact.trimmingCharacters(in: .whitespaces),
            status: ListingStatus.active.rawValue,
            createdAt: timestamp,
            updatedAt: timestamp
        )
    }
    
    // Reset form
    mutating func reset() {
        title = ""
        description = ""
        type = .lost
        category = .other
        city = ""
        area = ""
        contact = ""
        tags = ""
        dateTime = Date()
        error = nil
        showSuccess = false
    }
}

