import Foundation
import SwiftData

@Model
final class MissionPack {
    @Attribute(.unique) var id: UUID
    var codename: String
    var sector: String
    var isBuiltIn: Bool
    var createdAt: Date
    @Relationship(deleteRule: .cascade, inverse: \DirectiveSlot.pack)
    var directives: [DirectiveSlot]

    init(
        id: UUID = UUID(),
        codename: String,
        sector: String,
        isBuiltIn: Bool = false,
        createdAt: Date = .now,
        directives: [DirectiveSlot] = []
    ) {
        self.id = id
        self.codename = codename
        self.sector = sector
        self.isBuiltIn = isBuiltIn
        self.createdAt = createdAt
        self.directives = directives
    }
}
