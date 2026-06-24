import SwiftUI

struct HUDDashboard: View {
    @EnvironmentObject private var services: AppServices
    @StateObject private var engine = HologramScanEngine()
    @State private var packs: [MissionPack] = []
    @State private var records: [ScanRecord] = []
    @State private var selectedPackIndex = 0
    @State private var streak = 0

    private var activePack: MissionPack? {
        guard !packs.isEmpty else { return nil }
        return packs[min(selectedPackIndex, packs.count - 1)]
    }

    var body: some View {
        VStack(spacing: HUDSpacing.md) {
            header
            FuelCellStreak(streak: streak, todayScanned: todayHasScan)
            GeometryReader { geo in
                HStack(spacing: HUDSpacing.sm) {
                    MissionLogPanel(records: records)
                        .frame(width: geo.size.width * 0.33)
                    ScannerFrameView(
                        engine: engine,
                        activePack: activePack,
                        onScanComplete: handleDecoded
                    )
                    .frame(width: geo.size.width * 0.67 - HUDSpacing.sm)
                }
            }
        }
        .padding(.horizontal, HUDSpacing.md)
        .onAppear(perform: reload)
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(AppConstants.appName.uppercased())
                    .font(OrbitTheme.orbitron(18))
                    .foregroundStyle(OrbitTheme.text)
                Text("HOLOGRAPHIC SCANNER ONLINE")
                    .font(OrbitTheme.orbitron(10))
                    .foregroundStyle(OrbitTheme.mutedText)
            }
            Spacer()
            if packs.count > 1 {
                Menu {
                    ForEach(packs.indices, id: \.self) { idx in
                        Button(packs[idx].codename) { selectedPackIndex = idx }
                    }
                } label: {
                    HStack(spacing: 4) {
                        Text(activePack?.codename ?? "—")
                            .font(OrbitTheme.orbitron(11))
                        Image(systemName: "chevron.down")
                            .font(.system(size: 10))
                    }
                    .foregroundStyle(OrbitTheme.primary)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Capsule().stroke(OrbitTheme.primary.opacity(0.5), lineWidth: 1))
                }
            }
        }
    }

    private var todayHasScan: Bool {
        records.contains { $0.scannedAt.isToday }
    }

    private func reload() {
        packs = (try? services.archive.fetchPacks()) ?? []
        records = (try? services.archive.fetchRecords(limit: 12)) ?? []
        streak = (try? services.archive.currentStreak()) ?? 0
    }

    private func handleDecoded(_ directive: DecodedDirective) {
        let record = ScanRecord(
            packCodename: directive.packCodename,
            signal: directive.signal,
            payload: directive.payload
        )
        try? services.archive.saveScan(record)
        reload()
    }
}
