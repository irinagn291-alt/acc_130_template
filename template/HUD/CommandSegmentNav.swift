import SwiftUI

enum CommandSegment: String, CaseIterable, Identifiable {
    case dashboard = "HUD"
    case archive = "Archive"
    case stats = "Stats"
    case config = "Config"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .dashboard: "scope"
        case .archive: "tray.full.fill"
        case .stats: "chart.xyaxis.line"
        case .config: "gearshape.fill"
        }
    }
}

struct CommandSegmentNav: View {
    @Binding var selection: CommandSegment

    var body: some View {
        HStack(spacing: 0) {
            ForEach(CommandSegment.allCases) { segment in
                Button {
                    HapticsService.shared.selection()
                    withAnimation(.easeInOut(duration: 0.2)) { selection = segment }
                } label: {
                    VStack(spacing: 4) {
                        Image(systemName: segment.icon)
                            .font(.system(size: 14, weight: .semibold))
                        Text(segment.rawValue.uppercased())
                            .font(OrbitTheme.orbitron(9))
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .foregroundStyle(selection == segment ? OrbitTheme.text : OrbitTheme.mutedText)
                    .background(
                        selection == segment
                            ? OrbitTheme.surface.opacity(0.9)
                            : Color.clear
                    )
                }
            }
        }
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(OrbitTheme.background.opacity(0.6))
                .overlay(
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .stroke(OrbitTheme.gridLine, lineWidth: 1)
                )
        )
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}
