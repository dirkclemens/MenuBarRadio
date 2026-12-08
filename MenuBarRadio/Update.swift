//
//  Update.swift
//  MenuBarRadio
//
//  Einstellungen des Updaters (UpdateKit).
//

import Foundation
import UpdateKit

extension UpdateConfiguration {
    static var app: UpdateConfiguration {
        var configuration = UpdateConfiguration(
            appIdentifier: "MenuBarRadio",
            publicKey: "L19zjFTJCqf7GbeI86mVh9eZa7KJISzn5+xjkc7CVis=")
        #if DEBUG
        // Zum Testen ohne Release: -UpdateTestEndpoint <check.json> -UpdateTestFolder <Ordner>
        let defaults = UserDefaults.standard
        if let endpoint = defaults.string(forKey: "UpdateTestEndpoint"),
           let folder = defaults.string(forKey: "UpdateTestFolder") {
            configuration.endpoint = URL(filePath: endpoint)
            configuration.installFolders = [URL(filePath: folder, directoryHint: .isDirectory)]
        }
        #endif
        return configuration
    }
}
