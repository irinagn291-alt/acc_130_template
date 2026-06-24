import SwiftUI

struct MissionLogPanel: View {
    let records: [ScanRecord]

    var body: some View {
        VStack(alignment: .leading, spacing: HUDSpacing.sm) {
            Text("MISSION LOG")
                .font(OrbitTheme.orbitron(12))
                .foregroundStyle(OrbitTheme.accent)

            if records.isEmpty {
                VStack(spacing: HUDSpacing.sm) {
                    Image(systemName: "antenna.radiowaves.left.and.right")
                        .font(.system(size: 28))
                        .foregroundStyle(OrbitTheme.mutedText)
                    Text("NO SIGNALS")
                        .font(OrbitTheme.orbitron(11))
                        .foregroundStyle(OrbitTheme.mutedText)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: HUDSpacing.sm) {
                        ForEach(records, id: \.id) { record in
                            LogEntryRow(record: record)
                        }
                    }
                }
            }
        }
        .hudPanel()
    }
}

private struct LogEntryRow: View {
    let record: ScanRecord

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(record.signal)
                    .font(OrbitTheme.orbitron(10))
                    .foregroundStyle(OrbitTheme.primary)
                Spacer()
                Text(record.scannedAt, style: .time)
                    .font(OrbitTheme.orbitron(9))
                    .foregroundStyle(OrbitTheme.mutedText)
            }
            Text(record.payload)
                .font(.system(size: 12))
                .foregroundStyle(OrbitTheme.text)
                .lineLimit(2)
            Text(record.packCodename)
                .font(OrbitTheme.orbitron(9))
                .foregroundStyle(OrbitTheme.mutedText)
        }
        .padding(8)
        .background(
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(OrbitTheme.background.opacity(0.45))
        )
    }
}
