import SwiftUI

struct AppRouter: View {
    @EnvironmentObject private var services: AppServices
    @State private var segment: CommandSegment = .dashboard

    var body: some View {
        Group {
            if services.settings.hasCompletedOnboarding {
                mainShell
            } else {
                OnboardingView()
            }
        }
        .preferredColorScheme(.dark)
    }

    private var mainShell: some View {
        VStack(spacing: HUDSpacing.sm) {
            CommandSegmentNav(selection: $segment)
                .padding(.horizontal, HUDSpacing.md)
                .padding(.top, HUDSpacing.sm)

            Group {
                switch segment {
                case .dashboard:
                    HUDDashboard()
                case .archive:
                    ArchiveView()
                case .stats:
                    ScanStatsView()
                case .config:
                    SettingsView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .hudScreen()
    }
}
