//
//  FirestoreService.swift
//  Findit-Ios
//
//  Firestore database service
//

import Foundation
import FirebaseFirestore

class FirestoreService {
    static let shared = FirestoreService()
    private let db = Firestore.firestore()
    
    private init() {}
    
    // Collection references
    private var listingsCollection: CollectionReference {
        db.collection("listings")
    }
    
    // MARK: - Fetch Single Listing
    
    func fetchListing(id: String) async throws -> Listing? {
        let document = try await listingsCollection.document(id).getDocument()
        return try document.data(as: Listing.self)
    }
    
    // MARK: - Create Listing
    
    func createListing(_ listing: Listing) async throws {
        try listingsCollection.document(listing.id!).setData(from: listing)
    }
    
    // MARK: - Update Listing
    
    func updateListing(_ listing: Listing) async throws {
        try listingsCollection.document(listing.id!).setData(from: listing, merge: true)
    }
    
    // MARK: - Delete Listing
    
    func deleteListing(id: String) async throws {
        try await listingsCollection.document(id).delete()
    }
    
    // MARK: - Fetch User's Listings
    
    func fetchUserListings(userId: String) async throws -> [Listing] {
        let snapshot = try await listingsCollection
            .whereField("userId", isEqualTo: userId)
            .order(by: "createdAt", descending: true)
            .getDocuments()
        
        return try snapshot.documents.compactMap { document in
            try document.data(as: Listing.self)
        }
    }
    
    // MARK: - Fetch Listings
    
    func fetchListings(type: String? = nil, category: String? = nil) async throws -> [Listing] {
        var query: Query = listingsCollection
        
        // Apply type filter (server-side)
        if let type = type {
            query = query.whereField("type", isEqualTo: type)
        }
        
        // Apply category filter (server-side)
        if let category = category {
            query = query.whereField("category", isEqualTo: category)
        }
        
        // Order by date
        query = query.order(by: "createdAt", descending: true)
        
        let snapshot = try await query.getDocuments()
        
        var listings: [Listing] = []
        for document in snapshot.documents {
            do {
                let listing = try document.data(as: Listing.self)
                listings.append(listing)
            } catch {
                print("⚠️ Failed to decode document \(document.documentID): \(error)")
            }
        }
        
        print("📊 Firebase: Fetched \(listings.count) listings (type: \(type ?? "all"), category: \(category ?? "all"))")
        
        return listings
    }
}

