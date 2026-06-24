import SwiftUI
import SwiftData
import Combine

@MainActor
final class AppServices: ObservableObject {
    let settings: SettingsService
    let archive: MissionArchive

    private var cancellables = Set<AnyCancellable>()

    init(context: ModelContext) {
        settings = SettingsService()
        archive = MissionArchive(context: context)
        settings.objectWillChange
            .sink { [weak self] _ in self?.objectWillChange.send() }
            .store(in: &cancellables)
    }
}
