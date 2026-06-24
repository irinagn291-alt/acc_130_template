import SwiftUI

struct ScanStatsView: View {
    @EnvironmentObject private var services: AppServices
    @State private var records: [ScanRecord] = []
    @State private var streak = 0
    @State private var packs: [MissionPack] = []

    private var todayCount: Int {
        records.filter { $0.scannedAt.isToday }.count
    }

    private var weekCount: Int {
        let weekAgo = Calendar.current.date(byAdding: .day, value: -7, to: Date()) ?? Date()
        return records.filter { $0.scannedAt >= weekAgo }.count
    }

    var body: some View {
        ScrollView {
            VStack(spacing: HUDSpacing.md) {
                Text("SCAN ANALYTICS")
                    .font(OrbitTheme.orbitron(14))
                    .foregroundStyle(OrbitTheme.accent)
                    .frame(maxWidth: .infinity, alignment: .leading)

                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: HUDSpacing.sm) {
                    StatTile(label: "TOTAL SCANS", value: "\(records.count)", icon: "dot.radiowaves.left.and.right")
                    StatTile(label: "STREAK", value: "\(streak)D", icon: "fuelpump.fill")
                    StatTile(label: "TODAY", value: "\(todayCount)", icon: "sun.max.fill")
                    StatTile(label: "7-DAY", value: "\(weekCount)", icon: "calendar")
                }

                VStack(alignment: .leading, spacing: HUDSpacing.sm) {
                    Text("PACK DISTRIBUTION")
                        .font(OrbitTheme.orbitron(11))
                        .foregroundStyle(OrbitTheme.mutedText)

                    ForEach(packs, id: \.id) { pack in
                        let count = records.filter { $0.packCodename == pack.codename }.count
                        PackBar(codename: pack.codename, count: count, total: max(records.count, 1))
                    }
                }
                .hudPanel()
            }
            .padding(HUDSpacing.md)
        }
        .hudScreen()
        .onAppear { reload() }
    }

    private func reload() {
        records = (try? services.archive.fetchRecords()) ?? []
        streak = (try? services.archive.currentStreak()) ?? 0
        packs = (try? services.archive.fetchPacks()) ?? []
    }
}

private struct StatTile: View {
    let label: String
    let value: String
    let icon: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 16))
                .foregroundStyle(OrbitTheme.primary)
            Text(value)
                .font(OrbitTheme.orbitron(22))
                .foregroundStyle(OrbitTheme.text)
            Text(label)
                .font(OrbitTheme.orbitron(9))
                .foregroundStyle(OrbitTheme.mutedText)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .hudPanel()
    }
}

private struct PackBar: View {
    let codename: String
    let count: Int
    let total: Int

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(codename)
                    .font(OrbitTheme.orbitron(10))
                    .foregroundStyle(OrbitTheme.text)
                Spacer()
                Text("\(count)")
                    .font(OrbitTheme.orbitron(10))
                    .foregroundStyle(OrbitTheme.mutedText)
            }
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(OrbitTheme.background.opacity(0.5))
                    Capsule()
                        .fill(LinearGradient(colors: [OrbitTheme.secondary, OrbitTheme.accent], startPoint: .leading, endPoint: .trailing))
                        .frame(width: geo.size.width * CGFloat(count) / CGFloat(total))
                }
            }
            .frame(height: 6)
        }
    }
}
