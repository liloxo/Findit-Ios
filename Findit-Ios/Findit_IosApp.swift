//
//  Findit_IosApp.swift
//  Findit-Ios
//
//  Created by mac on 17/10/2025.
//

import SwiftUI
import FirebaseCore

@main
struct Findit_IosApp: App {
    
    init() {
        // Initialize Firebase
        FirebaseApp.configure()
        
        // Ensure user is authenticated on app start
        Task {
            try? await AuthService.shared.ensureAuthenticated()
        }
    }
    
    var body: some Scene {
        WindowGroup {
            MainTabView()
        }
    }
}
