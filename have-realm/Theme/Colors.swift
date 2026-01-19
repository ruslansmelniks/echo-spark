import SwiftUI

extension Color {
    // Coral shades (Primary)
    static let coral = Color(hue: 16/360, saturation: 0.85, brightness: 0.95)
    static let coral50 = Color(hue: 16/360, saturation: 0.85, brightness: 0.97)
    static let coral500 = Color(hue: 16/360, saturation: 0.85, brightness: 0.55)
    static let coral600 = Color(hue: 16/360, saturation: 0.85, brightness: 0.45)
    
    // Lavender shades (Secondary)
    static let lavender = Color(hue: 260/360, saturation: 0.50, brightness: 0.70)
    static let lavender100 = Color(hue: 260/360, saturation: 0.50, brightness: 0.95)
    static let lavender400 = Color(hue: 260/360, saturation: 0.50, brightness: 0.70)
    
    // Mint shades (Accent)
    static let mint = Color(hue: 165/360, saturation: 0.50, brightness: 0.70)
    static let mint100 = Color(hue: 165/360, saturation: 0.50, brightness: 0.95)
    static let mint400 = Color(hue: 165/360, saturation: 0.50, brightness: 0.70)
    
    // Warm neutrals
    static let warmBackground = Color(hue: 30/360, saturation: 0.25, brightness: 0.98)
    static let warmForeground = Color(hue: 30/360, saturation: 0.15, brightness: 0.15)
    static let warmMuted = Color(hue: 30/360, saturation: 0.10, brightness: 0.94)
    static let warmBorder = Color(hue: 30/360, saturation: 0.15, brightness: 0.90)
    
    // Category colors
    static func categoryColor(_ category: String) -> Color {
        switch category.lowercased() {
        case "ideas": return .coral
        case "nuggets": return Color.yellow
        case "reflections": return .lavender
        case "tasks": return .mint
        case "questions": return Color.blue
        default: return .gray
        }
    }
}
