//
//  Theme.swift
//  Somewhere
//
//  Visual system per Somewhere Brand System v1.1
//  Quiet, structurally simple, no decorative excess.
//

import SwiftUI

// MARK: - Color System

extension Color {

    struct Somewhere {
        // Light mode
        static let paperWhite = Color(hex: "F6F4EF")
        static let softCharcoal = Color(hex: "2C2C2A")
        static let warmGraphite = Color(hex: "4A4A47")
        static let fogGrey = Color(hex: "D8D6CF")
        static let mutedClay = Color(hex: "C2A28A")

        // Dark mode
        static let deepInk = Color(hex: "1E1F23")
        static let warmOffWhite = Color(hex: "E8E6E1")
        static let cardElevated = Color(hex: "25262A")
    }
}

// MARK: - Semantic Colors (Environment-aware)

struct SomewhereColors {
    let background: Color
    let primaryText: Color
    let secondaryText: Color
    let divider: Color
    let accent: Color

    static let light = SomewhereColors(
        background: .Somewhere.paperWhite,
        primaryText: .Somewhere.softCharcoal,
        secondaryText: .Somewhere.warmGraphite,
        divider: .Somewhere.fogGrey,
        accent: .Somewhere.mutedClay
    )

    static let dark = SomewhereColors(
        background: .Somewhere.deepInk,
        primaryText: .Somewhere.warmOffWhite,
        secondaryText: Color(hex: "A8A5A0"),
        divider: Color(hex: "3A3B3F"),
        accent: .Somewhere.mutedClay
    )
}

// MARK: - Hex Color Helper

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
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

// MARK: - Environment

struct SomewhereColorsKey: EnvironmentKey {
    static let defaultValue: SomewhereColors = .light
}

extension EnvironmentValues {
    var somewhereColors: SomewhereColors {
        get { self[SomewhereColorsKey.self] }
        set { self[SomewhereColorsKey.self] = newValue }
    }
}

// MARK: - Typography
// SF Pro Regular. Hierarchy from spacing, not weight.

struct SomewhereTypography {
    static let date = Font.system(size: 13, weight: .regular)
    static let readingTitle = Font.system(size: 17, weight: .regular)
    static let metadata = Font.system(size: 15, weight: .regular)
    static let metadataQuiet = Font.system(size: 12, weight: .regular)
    static let metadataQuieter = Font.system(size: 11, weight: .regular)
}

// MARK: - Layout Constants
// Whitespace carries structure. Unhurried rhythm.

struct SomewhereLayout {
    static let dividerOpacity: Double = 0.2
    static let dateToContent: CGFloat = 40
    static let activeToArchive: CGFloat = 56
    static let rowSpacing: CGFloat = 32
}
