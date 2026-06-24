import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var services: AppServices
    @State private var showDeleteConfirm = false

    var body: some View {
        NavigationStack {
        ScrollView {
            VStack(spacing: HUDSpacing.lg) {
                Text("SYSTEM CONFIG")
                    .font(OrbitTheme.orbitron(14))
                    .foregroundStyle(OrbitTheme.accent)
                    .frame(maxWidth: .infinity, alignment: .leading)

                configSection(title: "INTERFACE") {
                    toggleRow("Haptic Feedback", icon: "waveform", isOn: binding(\.hapticsEnabled))
                    divider
                    toggleRow("Sound Effects", icon: "speaker.wave.2.fill", isOn: binding(\.soundEnabled))
                    divider
                    toggleRow("Reduce Animations", icon: "tortoise.fill", isOn: binding(\.reduceAnimations))
                }

                configSection(title: "DATA") {
                    actionRow("Purge Archive", icon: "trash.fill", destructive: true) {
                        showDeleteConfirm = true
                    }
                }

                configSection(title: "LEGAL") {
                    NavigationLink { PortalPrivacyView() } label: {
                        linkRow("Privacy Policy", icon: "lock.shield.fill")
                    }
                    divider
                    NavigationLink { LegalDocumentView(type: .termsOfUse) } label: {
                        linkRow("Terms of Use", icon: "doc.text.fill")
                    }
                    divider
                    NavigationLink { PortalContactView() } label: {
                        linkRow("Contact", icon: "envelope.fill")
                    }
                }

                Text("\(AppConstants.appName) v\(Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0")")
                    .font(OrbitTheme.orbitron(10))
                    .foregroundStyle(OrbitTheme.mutedText)
            }
            .padding(HUDSpacing.md)
        }
        .hudScreen()
        .onAppear {
            HapticsService.shared.setEnabled(services.settings.hapticsEnabled)
        }
        .onChange(of: services.settings.hapticsEnabled) { _, enabled in
            HapticsService.shared.setEnabled(enabled)
        }
        .confirmationDialog("Purge all scan records?", isPresented: $showDeleteConfirm, titleVisibility: .visible) {
            Button("Purge", role: .destructive) { try? services.archive.deleteAllRecords() }
            Button("Cancel", role: .cancel) {}
        }
        }
    }

    private func binding(_ keyPath: ReferenceWritableKeyPath<SettingsService, Bool>) -> Binding<Bool> {
        Binding(get: { services.settings[keyPath: keyPath] }, set: { services.settings[keyPath: keyPath] = $0 })
    }

    private func configSection<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: HUDSpacing.xs) {
            Text(title)
                .font(OrbitTheme.orbitron(10))
                .foregroundStyle(OrbitTheme.mutedText)
            VStack(spacing: 0) { content() }
                .hudPanel()
        }
    }

    private var divider: some View {
        Divider().background(OrbitTheme.gridLine).padding(.leading, 44)
    }

    private func toggleRow(_ title: String, icon: String, isOn: Binding<Bool>) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon).foregroundStyle(OrbitTheme.primary).frame(width: 28)
            Text(title).font(.system(size: 15)).foregroundStyle(OrbitTheme.text)
            Spacer()
            Toggle("", isOn: isOn).labelsHidden().tint(OrbitTheme.accent)
        }
        .padding(12)
    }

    private func actionRow(_ title: String, icon: String, destructive: Bool = false, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .foregroundStyle(destructive ? OrbitTheme.accent : OrbitTheme.primary)
                    .frame(width: 28)
                Text(title).font(.system(size: 15)).foregroundStyle(OrbitTheme.text)
                Spacer()
            }
            .padding(12)
        }
    }

    private func linkRow(_ title: String, icon: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon).foregroundStyle(OrbitTheme.primary).frame(width: 28)
            Text(title).font(.system(size: 15)).foregroundStyle(OrbitTheme.text)
            Spacer()
            Image(systemName: "chevron.right").font(.system(size: 12)).foregroundStyle(OrbitTheme.mutedText)
        }
        .padding(12)
    }
}

struct OrbitContactView: View {
    @Environment(\.openURL) private var openURL

    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            Image(systemName: "envelope.fill")
                .font(.system(size: 44))
                .foregroundStyle(OrbitTheme.primary)
            Button("Open in Safari") {
                if let url = URL(string: AppConstants.contactURL) { openURL(url) }
            }
            .buttonStyle(.borderedProminent)
            .tint(OrbitTheme.primary)
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .hudScreen()
        .navigationTitle("Contact")
    }
}
