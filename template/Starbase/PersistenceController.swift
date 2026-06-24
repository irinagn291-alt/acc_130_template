import SwiftData
import SwiftUI

enum PersistenceController {
    static let schema = Schema([
        MissionPack.self,
        DirectiveSlot.self,
        ScanRecord.self
    ])

    static func makeContainer() throws -> ModelContainer {
        let config = ModelConfiguration(isStoredInMemoryOnly: false)
        return try ModelContainer(for: schema, configurations: [config])
    }
}
