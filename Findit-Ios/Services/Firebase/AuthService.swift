//
//  AuthService.swift
//  Findit-Ios
//
//  Firebase Authentication service
//

import Foundation
import FirebaseAuth

class AuthService {
    static let shared = AuthService()
    private init() {}
    
    var currentUserId: String? {
        Auth.auth().currentUser?.uid
    }
    
    var isAuthenticated: Bool {
        Auth.auth().currentUser != nil
    }
    
    // Ensure user is authenticated (checks first, then signs in if needed)
    func ensureAuthenticated() async throws -> String {
        // Check if already authenticated
        if let currentUser = Auth.auth().currentUser {
            print("ℹ️ User already signed in: \(currentUser.uid)")
            return currentUser.uid
        }
        
        // Not authenticated, sign in anonymously
        print("🔐 Signing in anonymously...")
        return try await signInAnonymously()
    }
    
    // Sign in anonymously
    func signInAnonymously() async throws -> String {
        let result = try await Auth.auth().signInAnonymously()
        print("✅ Anonymous user created: \(result.user.uid)")
        return result.user.uid
    }
    
    // Sign out
    func signOut() throws {
        try Auth.auth().signOut()
    }
}

