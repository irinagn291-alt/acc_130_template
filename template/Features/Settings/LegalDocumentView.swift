import SwiftUI

enum LegalDocumentType {
    case privacyPolicy
    case termsOfUse

    var title: String {
        switch self {
        case .privacyPolicy: "Privacy Policy"
        case .termsOfUse: "Terms of Use"
        }
    }

    var sections: [(heading: String, body: String)] {
        switch self {
        case .privacyPolicy:
            [
                ("Introduction", "This Privacy Policy explains how \(AppConstants.appName) (\"we\", \"us\", or \"our\") handles information when you use our mobile app. By using \(AppConstants.appName), you agree to this policy."),
                ("Information We Collect", "App content — including scan records, mission archives, preferences, and stats — is stored locally on your device. We do not require an account or login."),
                ("How We Use Information", "We use locally stored data to provide core app features such as holographic scanning, saving mission logs, showing stats, and remembering your settings."),
                ("Data Sharing", "We do not sell your personal information."),
                ("Data Retention", "Local app data remains on your device until you delete it, uninstall the app, or use in-app delete/reset options."),
                ("Children's Privacy", "\(AppConstants.appName) is not directed at children under 13. We do not knowingly collect personal information from children under 13."),
                ("Your Rights", "Depending on your location, you may have rights to access, correct, delete, or restrict certain processing of your information. To make a request, contact us using the details below."),
                ("Security", "We use reasonable technical and organizational measures designed to protect information. No method of storage or transmission is completely secure."),
                ("International Transfers", "If you use \(AppConstants.appName) outside your home country, information may be processed in other countries where our service providers operate."),
                ("Changes to This Policy", "We may update this Privacy Policy from time to time. Continued use of the app after changes become effective means you accept the updated policy."),
                ("Contact Us", "For privacy questions, contact us through the App Store listing or visit \(AppConstants.contactURL).")
            ]
        case .termsOfUse:
            [
                ("Acceptance", "By using \(AppConstants.appName), you agree to these Terms of Use. If you do not agree, please do not use the app."),
                ("Purpose", "\(AppConstants.appName) helps you discover daily mission directives through holographic scanning. Suggestions are for inspiration only and are not professional, medical, legal, or financial advice."),
                ("Your Responsibility", "You are responsible for how you use decoded directives from the app. Use your own judgment before acting on any result."),
                ("Content", "Mission packs contain preloaded directives for entertainment. You are responsible for how you interpret and act on scan results."),
                ("Availability", "The app is provided as-is, without warranties. We do not guarantee uninterrupted or error-free operation."),
                ("Liability", "To the fullest extent permitted by law, we are not liable for any damages arising from your use of the app or reliance on scan results."),
                ("Changes", "We may update these terms from time to time. Continued use after updates constitutes acceptance of the revised terms.")
            ]
        }
    }
}

struct LegalDocumentView: View {
    let type: LegalDocumentType

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                ForEach(Array(type.sections.enumerated()), id: \.offset) { _, section in
                    VStack(alignment: .leading, spacing: 8) {
                        Text(section.heading)
                            .font(.system(size: 17, weight: .bold, design: .rounded))
                        Text(section.body)
                            .font(.system(size: 15))
                            .foregroundStyle(OrbitTheme.mutedText)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
            .padding(20)
        }
        .hudScreen()
        .navigationTitle(type.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
