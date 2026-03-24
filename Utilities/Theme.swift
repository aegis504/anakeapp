import SwiftUI

struct Theme {
    // Warm tan/beige color palette from Figma
    static let background = Color(hex: "#FBF7F0")
    static let cardBackground = Color.white
    static let tan = Color(hex: "#E8DCC4")
    static let tanDark = Color(hex: "#D4C5A9")
    static let textPrimary = Color.black
    static let textSecondary = Color.gray
    static let border = Color(hex: "#E8DCC4")

    // Activity type colors
    static let timedPurple = Color(hex: "#9B6BD8")
    static let tallyRed = Color(hex: "#E85D75")
    static let measuredBlue = Color(hex: "#4A90E2")

    // Activity colors for customization
    static let activityColors: [Color] = [
        Color(hex: "#E85D75"), // Red
        Color(hex: "#F4A261"), // Orange
        Color(hex: "#E9C46A"), // Yellow
        Color(hex: "#2A9D8F"), // Teal
        Color(hex: "#4A90E2"), // Blue
        Color(hex: "#9B6BD8"), // Purple
        Color(hex: "#BC4B51"), // Dark Red
        Color(hex: "#8B7355"), // Brown
    ]
}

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
            (a, r, g, b) = (1, 1, 1, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }

    func toHex() -> String {
        guard let components = UIColor(self).cgColor.components else { return "#000000" }
        let r = Int(components[0] * 255.0)
        let g = Int(components[1] * 255.0)
        let b = Int(components[2] * 255.0)
        return String(format: "#%02X%02X%02X", r, g, b)
    }
}
