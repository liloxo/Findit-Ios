//
//  Spacing.swift
//  Findit-Ios
//
//  Spacing and dimensions for the FindIt app
//

import SwiftUI

// MARK: - App Spacing
struct AppSpacing {
    // Padding Sizes
    static let extraSmall: CGFloat = 4
    static let small: CGFloat = 8
    static let medium: CGFloat = 16
    static let large: CGFloat = 24
    static let extraLarge: CGFloat = 32
    static let xxLarge: CGFloat = 48
    
    // Corner Radius
    static let radiusSmall: CGFloat = 4
    static let radiusMedium: CGFloat = 8
    static let radiusLarge: CGFloat = 12
    static let radiusExtraLarge: CGFloat = 16
    static let radiusRound: CGFloat = 100
    
    // Icon Sizes
    static let iconSmall: CGFloat = 16
    static let iconMedium: CGFloat = 24
    static let iconLarge: CGFloat = 32
    static let iconExtraLarge: CGFloat = 48
    
    // Button Heights
    static let buttonSmall: CGFloat = 36
    static let buttonMedium: CGFloat = 48
    static let buttonLarge: CGFloat = 56
    
    // Card Sizes
    static let cardImageHeight: CGFloat = 200
    static let cardMinHeight: CGFloat = 120
    
    // List Item Heights
    static let listItemSmall: CGFloat = 48
    static let listItemMedium: CGFloat = 64
    static let listItemLarge: CGFloat = 80
}

// MARK: - Spacing Modifiers
extension View {
    func paddingXS() -> some View {
        self.padding(AppSpacing.extraSmall)
    }
    
    func paddingS() -> some View {
        self.padding(AppSpacing.small)
    }
    
    func paddingM() -> some View {
        self.padding(AppSpacing.medium)
    }
    
    func paddingL() -> some View {
        self.padding(AppSpacing.large)
    }
    
    func paddingXL() -> some View {
        self.padding(AppSpacing.extraLarge)
    }
    
    func cornerRadiusS() -> some View {
        self.clipShape(RoundedRectangle(cornerRadius: AppSpacing.radiusSmall))
    }
    
    func cornerRadiusM() -> some View {
        self.clipShape(RoundedRectangle(cornerRadius: AppSpacing.radiusMedium))
    }
    
    func cornerRadiusL() -> some View {
        self.clipShape(RoundedRectangle(cornerRadius: AppSpacing.radiusLarge))
    }
    
    func cornerRadiusXL() -> some View {
        self.clipShape(RoundedRectangle(cornerRadius: AppSpacing.radiusExtraLarge))
    }
}

