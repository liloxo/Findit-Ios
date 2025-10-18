//
//  Listing.swift
//  Findit-Ios
//
//  Main data model for lost and found items
//

import Foundation
import FirebaseFirestore

struct Listing: Identifiable, Codable, Equatable, Hashable {
    @DocumentID var id: String?
    let userId: String
    let type: String
    let title: String
    let description: String
    let category: String
    let city: String
    let area: String?
    let dateTime: Timestamp?
    let transportType: String?
    let tags: [String]
    let photoUris: [String]
    let contact: String
    let status: String
    let createdAt: Timestamp?
    let updatedAt: Timestamp?
    
    // Computed properties for enums
    var listingType: ListingType {
        ListingType(rawValue: type) ?? .lost
    }
    
    var listingCategory: Category {
        Category(rawValue: category) ?? .other
    }
    
    var listingStatus: ListingStatus {
        ListingStatus(rawValue: status) ?? .active
    }
    
    // Computed property for formatted date
    var formattedDate: String {
        guard let timestamp = createdAt else { return "Unknown" }
        let date = timestamp.dateValue()
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .full
        return formatter.localizedString(for: date, relativeTo: Date())
    }
    
    // Computed property for short date
    var shortDate: String {
        guard let timestamp = createdAt else { return "Unknown" }
        let date = timestamp.dateValue()
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        return formatter.string(from: date)
    }
}

// MARK: - Sample Data for Previews
extension Listing {
    static let sample1 = Listing(
        id: "1",
        userId: "user123",
        type: ListingType.lost.rawValue,
        title: "iPhone 14 Pro",
        description: "Lost my iPhone 14 Pro in blue color near Central Park. Has a case with a picture of my dog.",
        category: Category.phone.rawValue,
        city: "New York",
        area: "Manhattan",
        dateTime: Timestamp(date: Date().addingTimeInterval(-3600 * 24 * 2)),
        transportType: nil,
        tags: ["phone", "blue", "iphone"],
        photoUris: [],
        contact: "+1234567890",
        status: ListingStatus.active.rawValue,
        createdAt: Timestamp(date: Date().addingTimeInterval(-3600 * 24 * 2)),
        updatedAt: Timestamp(date: Date().addingTimeInterval(-3600 * 24 * 2))
    )
    
    static let sample2 = Listing(
        id: "2",
        userId: "user456",
        type: ListingType.found.rawValue,
        title: "Black Wallet",
        description: "Found a black leather wallet near the coffee shop on Main Street. Contains credit cards and ID.",
        category: Category.wallet.rawValue,
        city: "Los Angeles",
        area: "Downtown",
        dateTime: Timestamp(date: Date().addingTimeInterval(-3600 * 5)),
        transportType: nil,
        tags: ["wallet", "black", "leather"],
        photoUris: [],
        contact: "+1987654321",
        status: ListingStatus.active.rawValue,
        createdAt: Timestamp(date: Date().addingTimeInterval(-3600 * 5)),
        updatedAt: Timestamp(date: Date().addingTimeInterval(-3600 * 5))
    )
    
    static let sample3 = Listing(
        id: "3",
        userId: "user789",
        type: ListingType.lost.rawValue,
        title: "House Keys",
        description: "Lost my set of house keys with a blue keychain near the subway station.",
        category: Category.keys.rawValue,
        city: "Chicago",
        area: "Downtown",
        dateTime: Timestamp(date: Date().addingTimeInterval(-3600 * 24 * 7)),
        transportType: nil,
        tags: ["keys", "blue keychain"],
        photoUris: [],
        contact: "+1122334455",
        status: ListingStatus.resolved.rawValue,
        createdAt: Timestamp(date: Date().addingTimeInterval(-3600 * 24 * 7)),
        updatedAt: Timestamp(date: Date().addingTimeInterval(-3600 * 24 * 7))
    )
    
    // Array of samples
    static let samples = [sample1, sample2, sample3]
}

