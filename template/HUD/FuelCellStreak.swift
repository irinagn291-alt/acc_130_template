import SwiftUI

struct FuelCellStreak: View {
    let streak: Int
    let todayScanned: Bool
    private let cellCount = 7

    var body: some View {
        VStack(alignment: .leading, spacing: HUDSpacing.xs) {
            HStack {
                Text("FUEL CELLS")
                    .font(OrbitTheme.orbitron(11))
                    .foregroundStyle(OrbitTheme.mutedText)
                Spacer()
                Text("\(streak)D STREAK")
                    .font(OrbitTheme.orbitron(11))
                    .foregroundStyle(OrbitTheme.accent)
            }

            HStack(spacing: 6) {
                ForEach(0..<cellCount, id: \.self) { idx in
                    FuelCell(
                        filled: cellFilled(idx),
                        pulsing: idx == cellCount - 1 && todayScanned
                    )
                }
            }
        }
        .hudPanel()
    }

    private func cellFilled(_ index: Int) -> Bool {
        let offset = cellCount - 1 - index
        return offset < streak
    }
}

private struct FuelCell: View {
    let filled: Bool
    let pulsing: Bool
    @State private var glow = false

    var body: some View {
        RoundedRectangle(cornerRadius: 4, style: .continuous)
            .fill(
                filled
                    ? LinearGradient(colors: [OrbitTheme.primary, OrbitTheme.secondary], startPoint: .bottom, endPoint: .top)
                    : LinearGradient(colors: [OrbitTheme.surface.opacity(0.4), OrbitTheme.background.opacity(0.6)], startPoint: .bottom, endPoint: .top)
            )
            .frame(height: 22)
            .overlay(
                RoundedRectangle(cornerRadius: 4, style: .continuous)
                    .stroke(filled ? OrbitTheme.primary.opacity(0.8) : OrbitTheme.gridLine, lineWidth: 1)
            )
            .shadow(color: filled && pulsing ? OrbitTheme.accent.opacity(glow ? 0.7 : 0.2) : .clear, radius: 6)
            .onAppear {
                guard pulsing else { return }
                withAnimation(.easeInOut(duration: 1.2).repeatForever(autoreverses: true)) {
                    glow = true
                }
            }
    }
}
