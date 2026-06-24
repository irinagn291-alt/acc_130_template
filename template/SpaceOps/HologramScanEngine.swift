import Foundation
import Combine

struct DecodedDirective: Equatable {
    let packCodename: String
    let signal: String
    let payload: String
}

@MainActor
final class HologramScanEngine: ObservableObject {
    @Published private(set) var sweepPhase: CGFloat = 0
    @Published private(set) var isScanning = false
    @Published private(set) var lastDecoded: DecodedDirective?
    @Published private(set) var glitchIntensity: CGFloat = 0

    private var scanTask: Task<Void, Never>?

    func initiateScan(from pack: MissionPack?) {
        guard !isScanning, let pack, !pack.directives.isEmpty else { return }
        scanTask?.cancel()
        lastDecoded = nil
        isScanning = true
        sweepPhase = 0
        glitchIntensity = 0.2

        scanTask = Task {
            let duration: TimeInterval = 1.8
            let steps = 60
            for step in 0...steps {
                guard !Task.isCancelled else { return }
                let t = CGFloat(step) / CGFloat(steps)
                sweepPhase = t
                glitchIntensity = 0.15 + sin(t * .pi * 6) * 0.1
                try? await Task.sleep(nanoseconds: UInt64(duration / Double(steps) * 1_000_000_000))
            }
            guard !Task.isCancelled else { return }
            if let slot = pack.directives.randomElement() {
                lastDecoded = DecodedDirective(
                    packCodename: pack.codename,
                    signal: slot.signal,
                    payload: slot.payload
                )
                HapticsService.shared.notification(.success)
            }
            glitchIntensity = 0
            isScanning = false
        }
    }

    func abortScan() {
        scanTask?.cancel()
        isScanning = false
        sweepPhase = 0
        glitchIntensity = 0
    }
}
