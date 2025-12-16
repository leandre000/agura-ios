//
//  Theme.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import SwiftUI

struct Theme {
    // Primary Colors - Fuchsia Pink Brand
    static let primaryColor = Color(red: 0.98, green: 0.18, blue: 0.58) // Bright Fuchsia Pink
    static let primaryDark = Color(red: 0.6, green: 0.0, blue: 0.4) // Dark Magenta/Purple
    static let primaryLight = Color(red: 1.0, green: 0.3, blue: 0.7) // Light Fuchsia
    
    // Accent Colors
    static let accentColor = Color(red: 0.98, green: 0.18, blue: 0.58) // Fuchsia Pink
    static let accentDark = Color(red: 0.6, green: 0.0, blue: 0.4) // Dark Magenta
    
    // Background Colors
    static let backgroundColor = Color(red: 0.98, green: 0.98, blue: 0.99)
    static let cardBackground = Color.white
    static let secondaryBackground = Color(red: 0.95, green: 0.95, blue: 0.96)
    
    // Text Colors
    static let textPrimary = Color(red: 0.1, green: 0.1, blue: 0.1)
    static let textSecondary = Color(red: 0.5, green: 0.5, blue: 0.5)
    static let textTertiary = Color(red: 0.7, green: 0.7, blue: 0.7)
    
    // Status Colors
    static let successColor = Color(red: 0.2, green: 0.7, blue: 0.3)
    static let errorColor = Color(red: 0.9, green: 0.2, blue: 0.2)
    static let warningColor = Color(red: 1.0, green: 0.7, blue: 0.0)
    
    // Gradients
    static let primaryGradient = LinearGradient(
        colors: [primaryDark, primaryColor],
        startPoint: .top,
        endPoint: .bottom
    )
    
    // Splash Screen Gradient (Dark Magenta to Bright Fuchsia)
    static let splashGradient = LinearGradient(
        colors: [
            Color(red: 0.4, green: 0.0, blue: 0.3), // Dark magenta/purple
            Color(red: 0.98, green: 0.18, blue: 0.58) // Bright fuchsia pink
        ],
        startPoint: .top,
        endPoint: .bottom
    )
    
    static let accentGradient = LinearGradient(
        colors: [accentColor, accentDark],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    // Typography
    struct Typography {
        static let largeTitle = Font.system(size: 34, weight: .bold)
        static let title1 = Font.system(size: 28, weight: .bold)
        static let title2 = Font.system(size: 22, weight: .bold)
        static let title3 = Font.system(size: 20, weight: .semibold)
        static let headline = Font.system(size: 17, weight: .semibold)
        static let body = Font.system(size: 17, weight: .regular)
        static let callout = Font.system(size: 16, weight: .regular)
        static let subheadline = Font.system(size: 15, weight: .regular)
        static let footnote = Font.system(size: 13, weight: .regular)
        static let caption = Font.system(size: 12, weight: .regular)
    }
    
    // Spacing
    struct Spacing {
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
        static let xl: CGFloat = 32
        static let xxl: CGFloat = 48
    }
    
    // Corner Radius
    struct CornerRadius {
        static let small: CGFloat = 8
        static let medium: CGFloat = 12
        static let large: CGFloat = 16
        static let xlarge: CGFloat = 24
    }
    
    // Shadow
    static let cardShadow = Color.black.opacity(0.1)
}

