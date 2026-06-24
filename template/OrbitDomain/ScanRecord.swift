import Foundation
import SwiftData

enum ScanOutcome: String, Codable, CaseIterable {
    case decoded
    case archived
    case aborted
}

@Model
final class ScanRecord {
    @Attribute(.unique) var id: UUID
    var scannedAt: Date
    var packCodename: String
    var signal: String
    var payload: String
    var outcomeRaw: String

    var outcome: ScanOutcome {
        get { ScanOutcome(rawValue: outcomeRaw) ?? .decoded }
        set { outcomeRaw = newValue.rawValue }
    }

    init(
        id: UUID = UUID(),
        scannedAt: Date = .now,
        packCodename: String,
        signal: String,
        payload: String,
        outcome: ScanOutcome = .decoded
    ) {
        self.id = id
        self.scannedAt = scannedAt
        self.packCodename = packCodename
        self.signal = signal
        self.payload = payload
        self.outcomeRaw = outcome.rawValue
    }
}
