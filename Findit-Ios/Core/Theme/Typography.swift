//
//  Typography.swift
//  Findit-Ios
//
//  Text styles for the FindIt app
//

import SwiftUI

// MARK: - App Typography
struct AppTypography {
    // Display Styles (Large headings)
    static let displayLarge = Font.system(size: 57, weight: .regular)
    static let displayMedium = Font.system(size: 45, weight: .regular)
    static let displaySmall = Font.system(size: 36, weight: .regular)
    
    // Headline Styles
    static let headlineLarge = Font.system(size: 32, weight: .regular)
    static let headlineMedium = Font.system(size: 28, weight: .regular)
    static let headlineSmall = Font.system(size: 24, weight: .regular)
    
    // Title Styles
    static let titleLarge = Font.system(size: 22, weight: .regular)
    static let titleMedium = Font.system(size: 16, weight: .medium)
    static let titleSmall = Font.system(size: 14, weight: .medium)
    
    // Body Styles
    static let bodyLarge = Font.system(size: 16, weight: .regular)
    static let bodyMedium = Font.system(size: 14, weight: .regular)
    static let bodySmall = Font.system(size: 12, weight: .regular)
    
    // Label Styles
    static let labelLarge = Font.system(size: 14, weight: .medium)
    static let labelMedium = Font.system(size: 12, weight: .medium)
    static let labelSmall = Font.system(size: 11, weight: .medium)
}

// MARK: - Text Style Modifiers
extension View {
    func displayLarge() -> some View {
        self.font(AppTypography.displayLarge)
    }
    
    func displayMedium() -> some View {
        self.font(AppTypography.displayMedium)
    }
    
    func displaySmall() -> some View {
        self.font(AppTypography.displaySmall)
    }
    
    func headlineLarge() -> some View {
        self.font(AppTypography.headlineLarge)
    }
    
    func headlineMedium() -> some View {
        self.font(AppTypography.headlineMedium)
    }
    
    func headlineSmall() -> some View {
        self.font(AppTypography.headlineSmall)
    }
    
    func titleLarge() -> some View {
        self.font(AppTypography.titleLarge)
    }
    
    func titleMedium() -> some View {
        self.font(AppTypography.titleMedium)
    }
    
    func titleSmall() -> some View {
        self.font(AppTypography.titleSmall)
    }
    
    func bodyLarge() -> some View {
        self.font(AppTypography.bodyLarge)
    }
    
    func bodyMedium() -> some View {
        self.font(AppTypography.bodyMedium)
    }
    
    func bodySmall() -> some View {
        self.font(AppTypography.bodySmall)
    }
    
    func labelLarge() -> some View {
        self.font(AppTypography.labelLarge)
    }
    
    func labelMedium() -> some View {
        self.font(AppTypography.labelMedium)
    }
    
    func labelSmall() -> some View {
        self.font(AppTypography.labelSmall)
    }
}

