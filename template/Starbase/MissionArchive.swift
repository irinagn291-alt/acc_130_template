import Foundation
import SwiftData

@MainActor
final class MissionArchive {
    private let context: ModelContext

    init(context: ModelContext) {
        self.context = context
    }

    func fetchPacks() throws -> [MissionPack] {
        let descriptor = FetchDescriptor<MissionPack>(sortBy: [SortDescriptor(\.codename)])
        return try context.fetch(descriptor)
    }

    func fetchActivePack() throws -> MissionPack? {
        try fetchPacks().first
    }

    func fetchRecords(limit: Int? = nil) throws -> [ScanRecord] {
        var descriptor = FetchDescriptor<ScanRecord>(sortBy: [SortDescriptor(\.scannedAt, order: .reverse)])
        if let limit { descriptor.fetchLimit = limit }
        return try context.fetch(descriptor)
    }

    func saveScan(_ record: ScanRecord) throws {
        context.insert(record)
        try context.save()
    }

    func deleteAllRecords() throws {
        try context.fetch(FetchDescriptor<ScanRecord>()).forEach { context.delete($0) }
        try context.save()
    }

    func scanCount(on date: Date) throws -> Int {
        let start = date.startOfDay
        let end = Calendar.current.date(byAdding: .day, value: 1, to: start) ?? start
        let records = try fetchRecords()
        return records.filter { $0.scannedAt >= start && $0.scannedAt < end }.count
    }

    func currentStreak() throws -> Int {
        let calendar = Calendar.current
        var streak = 0
        var day = Date().startOfDay
        while try scanCount(on: day) > 0 {
            streak += 1
            guard let prev = calendar.date(byAdding: .day, value: -1, to: day) else { break }
            day = prev
        }
        return streak
    }
}
