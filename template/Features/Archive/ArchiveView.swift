import SwiftUI

struct ArchiveView: View {
    @EnvironmentObject private var services: AppServices
    @State private var records: [ScanRecord] = []

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: HUDSpacing.md) {
                Text("TRANSMISSION ARCHIVE")
                    .font(OrbitTheme.orbitron(14))
                    .foregroundStyle(OrbitTheme.accent)
                    .padding(.horizontal, HUDSpacing.md)

                if records.isEmpty {
                    EmptyHUDState(
                        icon: "tray",
                        title: "NO ARCHIVED SIGNALS",
                        message: "Decoded missions appear here after scanning."
                    )
                    .padding(.top, 60)
                } else {
                    LazyVStack(spacing: HUDSpacing.sm) {
                        ForEach(records, id: \.id) { record in
                            ArchiveRow(record: record)
                        }
                    }
                    .padding(.horizontal, HUDSpacing.md)
                }
            }
            .padding(.vertical, HUDSpacing.md)
        }
        .hudScreen()
        .onAppear { reload() }
    }

    private func reload() {
        records = (try? services.archive.fetchRecords()) ?? []
    }
}

private struct ArchiveRow: View {
    let record: ScanRecord

    var body: some View {
        VStack(alignment: .leading, spacing: HUDSpacing.xs) {
            HStack {
                Text(record.signal)
                    .font(OrbitTheme.orbitron(12))
                    .foregroundStyle(OrbitTheme.primary)
                Spacer()
                Text(record.scannedAt, style: .date)
                    .font(OrbitTheme.orbitron(10))
                    .foregroundStyle(OrbitTheme.mutedText)
            }
            Text(record.payload)
                .font(.system(size: 14))
                .foregroundStyle(OrbitTheme.text)
            HStack {
                Text(record.packCodename)
                    .font(OrbitTheme.orbitron(10))
                    .foregroundStyle(OrbitTheme.mutedText)
                Spacer()
                OutcomeBadge(outcome: record.outcome)
            }
        }
        .hudPanel()
    }
}

private struct OutcomeBadge: View {
    let outcome: ScanOutcome

    var body: some View {
        Text(outcome.rawValue.uppercased())
            .font(OrbitTheme.orbitron(9))
            .foregroundStyle(OrbitTheme.accent)
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .background(Capsule().stroke(OrbitTheme.accent.opacity(0.4), lineWidth: 1))
    }
}
