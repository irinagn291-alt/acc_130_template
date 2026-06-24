import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject private var services: AppServices
    @State private var page = 0

    private let pages: [OnboardingPage] = [
        OnboardingPage(
            glyph: "globe.americas.fill",
            code: "STEP-01",
            title: "Enter Deep Orbit",
            subtitle: "OrbitScan decodes holographic mission directives from the void.",
            tint: OrbitTheme.primary
        ),
        OnboardingPage(
            glyph: "viewfinder.circle",
            code: "STEP-02",
            title: "Sweep & Decode",
            subtitle: "Run the scanner beam across the frame to reveal a random directive.",
            tint: OrbitTheme.secondary
        ),
        OnboardingPage(
            glyph: "fuelpump.fill",
            code: "STEP-03",
            title: "Fuel Your Streak",
            subtitle: "Daily scans charge fuel cells and extend your orbital streak.",
            tint: OrbitTheme.accent
        ),
        OnboardingPage(
            glyph: "antenna.radiowaves.left.and.right",
            code: "STEP-04",
            title: "Log Transmissions",
            subtitle: "Archive decoded signals, review stats, and configure your HUD.",
            tint: OrbitTheme.primary
        )
    ]

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("ORBITSCAN")
                    .font(OrbitTheme.orbitron(12))
                    .foregroundStyle(OrbitTheme.mutedText)
                Spacer()
                Button("SKIP") { finish() }
                    .font(OrbitTheme.orbitron(11))
                    .foregroundStyle(OrbitTheme.mutedText)
            }
            .padding(.horizontal, 20)
            .padding(.top, 12)

            TabView(selection: $page) {
                ForEach(pages.indices, id: \.self) { idx in
                    OnboardingPageView(page: pages[idx]).tag(idx)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .always))

            HUDButton(
                title: page == pages.count - 1 ? "ACTIVATE HUD" : "CONTINUE",
                icon: page == pages.count - 1 ? "power" : "chevron.right"
            ) {
                if page == pages.count - 1 { finish() }
                else { withAnimation { page += 1 } }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 24)
        }
        .hudScreen()
    }

    private func finish() {
        Task { @MainActor in
            services.settings.hasCompletedOnboarding = true
        }
    }
}

struct OnboardingPage {
    let glyph: String
    let code: String
    let title: String
    let subtitle: String
    let tint: Color
}

struct OnboardingPageView: View {
    let page: OnboardingPage

    var body: some View {
        VStack(spacing: 28) {
            Spacer()
            ZStack {
                Circle()
                    .stroke(page.tint.opacity(0.3), lineWidth: 1)
                    .frame(width: 200, height: 200)
                Circle()
                    .fill(page.tint.opacity(0.1))
                    .frame(width: 160, height: 160)
                Image(systemName: page.glyph)
                    .font(.system(size: 64, weight: .thin))
                    .foregroundStyle(page.tint)
            }
            VStack(spacing: 10) {
                Text(page.code)
                    .font(OrbitTheme.orbitron(11))
                    .foregroundStyle(OrbitTheme.accent)
                Text(page.title)
                    .font(OrbitTheme.orbitron(22))
                    .foregroundStyle(OrbitTheme.text)
                    .multilineTextAlignment(.center)
                Text(page.subtitle)
                    .font(.system(size: 15))
                    .foregroundStyle(OrbitTheme.mutedText)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 36)
            }
            Spacer()
            Spacer()
        }
    }
}
