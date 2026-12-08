//
//  SandboxMigration.swift
//  MenuBarRadio
//

import Foundation

/// Übernimmt einmalig Einstellungen und Daten aus dem früheren Sandbox-Container.
/// Es wird nur kopiert; der Container bleibt als Sicherung stehen.
enum SandboxMigration {
    private static let done = "MigratedFromSandbox"

    /// - Parameter folders: eigene Ordner der App unter „Application Support“. Nur diese werden
    ///   kopiert: Im Container liegen auch Verknüpfungen und Ordner des Systems.
    static func run(folders: [String] = [],
                    home: URL = .homeDirectory,
                    bundleID: String = Bundle.main.bundleIdentifier ?? "",
                    defaults: UserDefaults = .standard) {
        guard !bundleID.isEmpty, !defaults.bool(forKey: done) else { return }
        let library = home.appending(path: "Library/Containers/\(bundleID)/Data/Library")

        let plist = library.appending(path: "Preferences/\(bundleID).plist")
        if FileManager.default.fileExists(atPath: plist.path) {
            // Nicht lesbar (Zugriff verweigert): beim nächsten Start erneut versuchen.
            guard let old = NSDictionary(contentsOf: plist) as? [String: Any] else { return }
            // Der Container hat den aktuellen Stand. Außerhalb können noch alte Werte aus der
            // Zeit vor der Sandbox liegen, die deshalb überschrieben werden.
            for (key, value) in old {
                defaults.set(value, forKey: key)
            }
        }
        for folder in folders {
            copy(library.appending(path: "Application Support/\(folder)"),
                 to: home.appending(path: "Library/Application Support/\(folder)"))
        }
        defaults.set(true, forKey: done)
    }

    /// Kopiert, was am Ziel noch fehlt; vorhandene Dateien bleiben unverändert.
    private static func copy(_ source: URL, to target: URL) {
        let files = FileManager.default
        guard let names = try? files.contentsOfDirectory(atPath: source.path) else { return }
        try? files.createDirectory(at: target, withIntermediateDirectories: true)
        for name in names {
            let from = source.appending(path: name), to = target.appending(path: name)
            var isFolder: ObjCBool = false
            if !files.fileExists(atPath: to.path, isDirectory: &isFolder) {
                try? files.copyItem(at: from, to: to)
            } else if isFolder.boolValue {
                copy(from, to: to)
            }
        }
    }
}
