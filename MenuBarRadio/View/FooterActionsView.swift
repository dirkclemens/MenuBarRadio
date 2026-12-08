import AboutKit
import SwiftUI
import UpdateKit

/// Footer actions row (settings, about + quit).
struct FooterActionsView: View {
    var body: some View {
        HStack {
            SettingsLink {
                Image(systemName: "gear")
                    .font(.system(size: 12))
            }
            .help("Settings")
            Spacer()
            Button(action: { AboutWindowController.shared.show(.app) }) {
                Image(systemName: "info.circle")
                    .font(.system(size: 12))
            }
            .foregroundColor(.secondary)
            .help("About MenuBar Radio")
            Button(action: { Updater.shared.checkNow() }) {
                Image(systemName: "arrow.triangle.2.circlepath")
                    .font(.system(size: 12))
            }
            .foregroundColor(.secondary)
            .help("Check for Updates…")
            Button(action: { NSApp.terminate(nil) }) {
                Image(systemName: "power")
                    .font(.system(size: 12))
            }
            .foregroundColor(.secondary)
            .help("Quit MenuBar Radio")
        }
        .font(.caption)
    }
}
