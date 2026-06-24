import Foundation

@MainActor
final class SettingsService: ObservableObject {
    @Published var soundEnabled: Bool {
        didSet { UserDefaults.standard.set(soundEnabled, forKey: AppConstants.soundEnabledKey) }
    }
    @Published var hapticsEnabled: Bool {
        didSet { UserDefaults.standard.set(hapticsEnabled, forKey: AppConstants.hapticsEnabledKey) }
    }
    @Published var reduceAnimations: Bool {
        didSet { UserDefaults.standard.set(reduceAnimations, forKey: AppConstants.reduceAnimationsKey) }
    }
    @Published var hasCompletedOnboarding: Bool {
        didSet { UserDefaults.standard.set(hasCompletedOnboarding, forKey: AppConstants.hasCompletedOnboardingKey) }
    }

    init() {
        let defaults = UserDefaults.standard
        if defaults.object(forKey: AppConstants.soundEnabledKey) == nil {
            defaults.set(true, forKey: AppConstants.soundEnabledKey)
        }
        if defaults.object(forKey: AppConstants.hapticsEnabledKey) == nil {
            defaults.set(true, forKey: AppConstants.hapticsEnabledKey)
        }
        soundEnabled = defaults.bool(forKey: AppConstants.soundEnabledKey)
        hapticsEnabled = defaults.bool(forKey: AppConstants.hapticsEnabledKey)
        reduceAnimations = defaults.bool(forKey: AppConstants.reduceAnimationsKey)
        hasCompletedOnboarding = defaults.bool(forKey: AppConstants.hasCompletedOnboardingKey)
    }
}
