import SwiftUI

/// The kinds of ping a user can send. `general` is the plain red-button tap;
/// the rest are the typed pings revealed by the fan-out menu (wired in Slice 6).
enum PingType: String, CaseIterable, Identifiable {
    case general, temperature, diaper, milk, sound, light

    var id: String { rawValue }

    var label: String {
        switch self {
        case .general: return "Ping"
        case .temperature: return "Temperature"
        case .diaper: return "Diaper"
        case .milk: return "Milk"
        case .sound: return "Sound"
        case .light: return "Light"
        }
    }

    /// SF Symbol name. Placeholders — easily swapped for custom art later.
    var icon: String {
        switch self {
        case .general: return "bell.fill"
        case .temperature: return "thermometer"
        case .diaper: return "drop.fill"
        case .milk: return "cup.and.saucer.fill"
        case .sound: return "speaker.wave.2.fill"
        case .light: return "lightbulb.fill"
        }
    }

    /// Soft-pastel bubble fill. `general` is the red hero. Used from Slice 6.
    var tint: Color {
        switch self {
        case .general: return .red
        case .temperature: return Color(red: 1.00, green: 0.80, blue: 0.64) // peach
        case .diaper: return Color(red: 0.68, green: 0.93, blue: 0.78)      // mint
        case .milk: return Color(red: 0.69, green: 0.85, blue: 0.99)        // baby-blue
        case .sound: return Color(red: 0.80, green: 0.76, blue: 0.96)       // lavender
        case .light: return Color(red: 0.99, green: 0.93, blue: 0.66)       // butter
        }
    }

    /// Deepened shade of `tint`, used for the icon + label so they stay legible
    /// on the light pastel bubbles.
    var iconTint: Color {
        guard self != .general else { return .white }
        return tint.deepened()
    }
}

private extension Color {
    /// A darker, more saturated variant for legible icons on pastel fills.
    func deepened() -> Color {
        let ui = UIColor(self)
        var h: CGFloat = 0, s: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        ui.getHue(&h, saturation: &s, brightness: &b, alpha: &a)
        return Color(hue: Double(h),
                     saturation: Double(min(s * 1.7, 1.0)),
                     brightness: Double(b * 0.55))
    }
}
