import Foundation
import SwiftData

@Model
final class DirectiveSlot {
    @Attribute(.unique) var id: UUID
    var signal: String
    var payload: String
    var priority: Int
    var pack: MissionPack?

    init(id: UUID = UUID(), signal: String, payload: String, priority: Int = 0) {
        self.id = id
        self.signal = signal
        self.payload = payload
        self.priority = priority
    }
}
