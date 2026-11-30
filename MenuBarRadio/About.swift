import AboutKit
import Foundation

extension AboutConfiguration {
    /// Contents of the “About MenuBarRadio” window (AboutKit).
    static let app = AboutConfiguration(
        tagline: "Web radio in the menu bar – with live metadata, cover art and lyrics.",
        links: [
            .sourceCode(URL(string: "https://github.com/dirkclemens/MenuBarRadio")!),
            .website(URL(string: "https://www.adcore.de/public/MenuBarRadio/landing.html")!),
            .feedback(URL(string: "https://github.com/dirkclemens/MenuBarRadio/issues")!)
        ],
        license: "PolyForm Noncommercial 1.0.0",
        publisher: "adcore.de",
        copyright: "© 2026 Dirk Clemens"
    )
}
