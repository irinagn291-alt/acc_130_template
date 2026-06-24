import SwiftUI

enum OrbitTheme {
    static let primary = Color(hex: "4895EF")
    static let secondary = Color(hex: "4361EE")
    static let accent = Color(hex: "F72585")
    static let background = Color(hex: "03045E")
    static let surface = Color(hex: "023E8A")
    static let text = Color(hex: "CAF0F8")
    static let mutedText = Color(hex: "CAF0F8").opacity(0.65)
    static let gridLine = Color(hex: "4895EF").opacity(0.25)
    static let glow = Color(hex: "F72585").opacity(0.45)

    static var hudGradient: LinearGradient {
        LinearGradient(
            colors: [background, surface.opacity(0.85), background],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    static func orbitron(_ size: CGFloat, weight: Font.Weight = .bold) -> Font {
        .system(size: size, weight: weight, design: .monospaced)
    }
}

enum HUDSpacing {
    static let xs: CGFloat = 6
    static let sm: CGFloat = 10
    static let md: CGFloat = 16
    static let lg: CGFloat = 24
}

extension View {
    func hudScreen() -> some View {
        scrollContentBackground(.hidden)
            .background(OrbitTheme.hudGradient.ignoresSafeArea())
    }

    func hudPanel() -> some View {
        padding(HUDSpacing.md)
            .background(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(OrbitTheme.surface.opacity(0.55))
                    .overlay(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .stroke(OrbitTheme.gridLine, lineWidth: 1)
                    )
            )
    }
}
