//
//  Colors.swift
//  Findit-Ios
//
//  Theme colors for the FindIt app
//  Automatically adapts to light/dark mode
//

import SwiftUI

// MARK: - App Colors
struct AppColors {
    // Primary Colors
    static let primary = Color(light: "6750A4", dark: "D0BCFF")
    static let onPrimary = Color(light: "FFFFFF", dark: "381E72")
    static let primaryContainer = Color(light: "EADDFF", dark: "4F378B")
    static let onPrimaryContainer = Color(light: "21005E", dark: "EADDFF")
    
    // Secondary Colors
    static let secondary = Color(light: "625B71", dark: "CCC2DC")
    static let onSecondary = Color(light: "FFFFFF", dark: "332D41")
    static let secondaryContainer = Color(light: "E8DEF8", dark: "4A4458")
    static let onSecondaryContainer = Color(light: "1E192B", dark: "E8DEF8")
    
    // Tertiary Colors
    static let tertiary = Color(light: "7D5260", dark: "EFB8C8")
    static let onTertiary = Color(light: "FFFFFF", dark: "492532")
    static let tertiaryContainer = Color(light: "FFD8E4", dark: "633B48")
    static let onTertiaryContainer = Color(light: "370B1E", dark: "FFD8E4")
    
    // Error Colors
    static let error = Color(light: "B3261E", dark: "F2B8B5")
    static let onError = Color(light: "FFFFFF", dark: "601410")
    static let errorContainer = Color(light: "F9DEDC", dark: "8C1D18")
    static let onErrorContainer = Color(light: "410E0B", dark: "F9DEDC")
    
    // Background Colors
    static let background = Color(light: "FFFBFE", dark: "1C1B1F")
    static let onBackground = Color(light: "1C1B1F", dark: "E6E1E5")
    
    // Surface Colors
    static let surface = Color(light: "FFFBFE", dark: "1C1B1F")
    static let onSurface = Color(light: "1C1B1F", dark: "E6E1E5")
    static let surfaceVariant = Color(light: "E7E0EC", dark: "49454F")
    static let onSurfaceVariant = Color(light: "49454E", dark: "CAC4D0")
    
    // Outline
    static let outline = Color(light: "79747E", dark: "938F99")
    static let outlineVariant = Color(light: "CAC4D0", dark: "49454F")
    
    // Custom App Colors
    static let success = Color(light: "4CAF50", dark: "81C784")
    static let warning = Color(light: "FF9800", dark: "FFB74D")
    static let info = Color(light: "2196F3", dark: "64B5F6")
}

// MARK: - Color Extensions

// Extension for hex string
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

// Extension for adaptive light/dark mode colors
extension Color {
    init(light: String, dark: String) {
        self.init(uiColor: UIColor { traitCollection in
            switch traitCollection.userInterfaceStyle {
            case .dark:
                return UIColor(Color(hex: dark))
            default:
                return UIColor(Color(hex: light))
            }
        })
    }
}

