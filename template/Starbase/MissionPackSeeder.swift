import Foundation
import SwiftData

enum MissionPackSeeder {
    private static let seededKey = "orbitscan_seeded_packs"

    static func seedIfNeeded(context: ModelContext) {
        guard !UserDefaults.standard.bool(forKey: seededKey) else { return }
        builtInPacks().forEach { context.insert($0) }
        try? context.save()
        UserDefaults.standard.set(true, forKey: seededKey)
    }

    private static func builtInPacks() -> [MissionPack] {
        [
            makePack(
                codename: "NEBULA-7",
                sector: "Deep Orbit",
                directives: [
                    ("SIG-01", "Recalibrate sleep cycle by 30 minutes"),
                    ("SIG-02", "Hydrate before first comms check"),
                    ("SIG-03", "Walk 12 minutes in low-gravity mode"),
                    ("SIG-04", "Log one gratitude transmission"),
                    ("SIG-05", "Stretch core stabilizers"),
                    ("SIG-06", "Power down screens 45 min early")
                ]
            ),
            makePack(
                codename: "PULSAR-3",
                sector: "Station Ops",
                directives: [
                    ("SIG-A1", "Prep a protein-rich ration"),
                    ("SIG-A2", "Tidy command deck surfaces"),
                    ("SIG-A3", "Send a check-in ping to crew"),
                    ("SIG-A4", "Review tomorrow's flight plan"),
                    ("SIG-A5", "Sort cargo bay clutter"),
                    ("SIG-A6", "Brew stellar tea ritual")
                ]
            ),
            makePack(
                codename: "VOID-9",
                sector: "Wellness Bay",
                directives: [
                    ("SIG-X1", "Five-minute breath hold drill"),
                    ("SIG-X2", "Journal one orbital insight"),
                    ("SIG-X3", "Practice mindful docking"),
                    ("SIG-X4", "Listen to ambient void waves"),
                    ("SIG-X5", "Declutter one data shard"),
                    ("SIG-X6", "Perform gratitude scan")
                ]
            ),
            makePack(
                codename: "COMET-5",
                sector: "Social Relay",
                directives: [
                    ("SIG-C1", "Message a distant ally"),
                    ("SIG-C2", "Share a mission highlight"),
                    ("SIG-C3", "Plan a co-op excursion"),
                    ("SIG-C4", "Compliment a crew member"),
                    ("SIG-C5", "Host a micro debrief circle"),
                    ("SIG-C6", "Send a postcard from orbit")
                ]
            )
        ]
    }

    private static func makePack(
        codename: String,
        sector: String,
        directives: [(String, String)]
    ) -> MissionPack {
        let pack = MissionPack(codename: codename, sector: sector, isBuiltIn: true)
        pack.directives = directives.enumerated().map { idx, item in
            DirectiveSlot(signal: item.0, payload: item.1, priority: idx)
        }
        return pack
    }
}
