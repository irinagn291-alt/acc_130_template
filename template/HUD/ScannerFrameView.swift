import SwiftUI

struct ScannerFrameView: View {
    @ObservedObject var engine: HologramScanEngine
    let activePack: MissionPack?
    let onScanComplete: (DecodedDirective) -> Void

    var body: some View {
        VStack(spacing: HUDSpacing.md) {
            ZStack {
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(OrbitTheme.background.opacity(0.7))
                    .overlay(gridOverlay)
                    .overlay(cornerBrackets)
                    .overlay(sweepLine)
                    .overlay(decodedOverlay)

                if !engine.isScanning && engine.lastDecoded == nil {
                    VStack(spacing: HUDSpacing.sm) {
                        Image(systemName: "viewfinder")
                            .font(.system(size: 44, weight: .thin))
                            .foregroundStyle(OrbitTheme.primary.opacity(0.7))
                        Text("AWAITING SCAN")
                            .font(OrbitTheme.orbitron(12))
                            .foregroundStyle(OrbitTheme.mutedText)
                    }
                }
            }
            .frame(maxHeight: .infinity)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .stroke(
                        LinearGradient(
                            colors: [OrbitTheme.primary, OrbitTheme.accent.opacity(0.6)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 1.5
                    )
            )

            scanControls
        }
        .hudPanel()
        .onChange(of: engine.lastDecoded) { _, decoded in
            if let decoded { onScanComplete(decoded) }
        }
    }

    private var gridOverlay: some View {
        Canvas { context, size in
            let spacing: CGFloat = 24
            var path = Path()
            stride(from: 0, through: size.width, by: spacing).forEach { x in
                path.move(to: CGPoint(x: x, y: 0))
                path.addLine(to: CGPoint(x: x, y: size.height))
            }
            stride(from: 0, through: size.height, by: spacing).forEach { y in
                path.move(to: CGPoint(x: 0, y: y))
                path.addLine(to: CGPoint(x: size.width, y: y))
            }
            context.stroke(path, with: .color(OrbitTheme.gridLine), lineWidth: 0.5)
        }
    }

    private var cornerBrackets: some View {
        GeometryReader { geo in
            let len: CGFloat = 18
            Path { p in
                p.move(to: CGPoint(x: 12, y: 12 + len))
                p.addLine(to: CGPoint(x: 12, y: 12))
                p.addLine(to: CGPoint(x: 12 + len, y: 12))
                p.move(to: CGPoint(x: geo.size.width - 12 - len, y: 12))
                p.addLine(to: CGPoint(x: geo.size.width - 12, y: 12))
                p.addLine(to: CGPoint(x: geo.size.width - 12, y: 12 + len))
                p.move(to: CGPoint(x: 12, y: geo.size.height - 12 - len))
                p.addLine(to: CGPoint(x: 12, y: geo.size.height - 12))
                p.addLine(to: CGPoint(x: 12 + len, y: geo.size.height - 12))
                p.move(to: CGPoint(x: geo.size.width - 12 - len, y: geo.size.height - 12))
                p.addLine(to: CGPoint(x: geo.size.width - 12, y: geo.size.height - 12))
                p.addLine(to: CGPoint(x: geo.size.width - 12, y: geo.size.height - 12 - len))
            }
            .stroke(OrbitTheme.accent, lineWidth: 2)
        }
    }

    @ViewBuilder
    private var sweepLine: some View {
        if engine.isScanning || engine.sweepPhase > 0 {
            GeometryReader { geo in
                Rectangle()
                    .fill(
                        LinearGradient(
                            colors: [.clear, OrbitTheme.accent.opacity(0.3), OrbitTheme.primary, OrbitTheme.accent.opacity(0.3), .clear],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(height: 3)
                    .blur(radius: 1)
                    .offset(y: geo.size.height * engine.sweepPhase)
                    .shadow(color: OrbitTheme.accent.opacity(0.8), radius: 8)
            }
        }
    }

    @ViewBuilder
    private var decodedOverlay: some View {
        if let decoded = engine.lastDecoded, !engine.isScanning {
            VStack(spacing: HUDSpacing.sm) {
                Text(decoded.signal)
                    .font(OrbitTheme.orbitron(14))
                    .foregroundStyle(OrbitTheme.accent)
                Text(decoded.payload)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundStyle(OrbitTheme.text)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, HUDSpacing.md)
                Text(decoded.packCodename)
                    .font(OrbitTheme.orbitron(10))
                    .foregroundStyle(OrbitTheme.mutedText)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(OrbitTheme.surface.opacity(0.85))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .stroke(OrbitTheme.accent.opacity(0.5), lineWidth: 1)
                    )
            )
            .transition(.scale.combined(with: .opacity))
        }
    }

    private var scanControls: some View {
        HStack(spacing: HUDSpacing.sm) {
            if let pack = activePack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("PACK")
                        .font(OrbitTheme.orbitron(9))
                        .foregroundStyle(OrbitTheme.mutedText)
                    Text(pack.codename)
                        .font(OrbitTheme.orbitron(13))
                        .foregroundStyle(OrbitTheme.text)
                }
                Spacer()
            }
            Button {
                HapticsService.shared.impact(.medium)
                engine.initiateScan(from: activePack)
            } label: {
                HStack(spacing: 8) {
                    Image(systemName: engine.isScanning ? "waveform" : "dot.radiowaves.left.and.right")
                    Text(engine.isScanning ? "DECODING..." : "INITIATE SCAN")
                        .font(OrbitTheme.orbitron(12))
                }
                .foregroundStyle(.white)
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(
                    Capsule()
                        .fill(
                            LinearGradient(
                                colors: [OrbitTheme.secondary, OrbitTheme.accent],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                )
            }
            .disabled(engine.isScanning || activePack == nil)
            .opacity(engine.isScanning || activePack == nil ? 0.5 : 1)
        }
    }
}
