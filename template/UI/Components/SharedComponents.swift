import SwiftUI

struct HUDButton: View {
    let title: String
    var icon: String? = nil
    var isLoading: Bool = false
    var isDisabled: Bool = false
    let action: () -> Void

    var body: some View {
        Button {
            HapticsService.shared.impact(.light)
            action()
        } label: {
            HStack(spacing: 10) {
                if isLoading {
                    ProgressView().tint(.white)
                } else {
                    if let icon {
                        Image(systemName: icon).font(.system(size: 15, weight: .semibold))
                    }
                    Text(title).font(OrbitTheme.orbitron(13))
                }
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 52)
            .background(
                LinearGradient(
                    colors: [OrbitTheme.secondary, OrbitTheme.accent],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            .shadow(color: OrbitTheme.glow, radius: 10, x: 0, y: 4)
            .opacity(isDisabled ? 0.5 : 1)
        }
        .disabled(isDisabled || isLoading)
    }
}

struct EmptyHUDState: View {
    let icon: String
    let title: String
    let message: String

    var body: some View {
        VStack(spacing: HUDSpacing.md) {
            Image(systemName: icon)
                .font(.system(size: 44, weight: .thin))
                .foregroundStyle(OrbitTheme.primary.opacity(0.6))
            Text(title)
                .font(OrbitTheme.orbitron(13))
                .foregroundStyle(OrbitTheme.text)
            Text(message)
                .font(.system(size: 14))
                .foregroundStyle(OrbitTheme.mutedText)
                .multilineTextAlignment(.center)
        }
        .padding(HUDSpacing.lg)
    }
}

struct ShareSheet: UIViewControllerRepresentable {
    let items: [Any]

    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: items, applicationActivities: nil)
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}
