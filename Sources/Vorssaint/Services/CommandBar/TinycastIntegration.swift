// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

import AppKit

/// The embedded copy and the standalone Sonoma build have separate URL schemes
/// and preferences. Never dispatch a command to the system's default URL handler.
struct TinycastTarget {
    static let sonomaID = "com.abueammar.tinycast.sonoma"

    let applicationURL: URL
    let bundleID: String
    private let scheme: String

    static func embedded(in host: URL, hostID: String) -> Self {
        let identifier = hostID + ".tinycast"
        return Self(applicationURL: host.appendingPathComponent("Contents/Helpers/Tinycast.app", isDirectory: true),
                    bundleID: identifier, scheme: identifier)
    }

    static func sonoma(at url: URL) -> Self {
        Self(applicationURL: url, bundleID: sonomaID, scheme: "tinycast-sonoma")
    }

    var isInstalled: Bool {
        guard let bundle = Bundle(url: applicationURL),
              bundle.bundleIdentifier == bundleID,
              bundle.object(forInfoDictionaryKey: "TinycastURLScheme") as? String == scheme,
              let executable = bundle.executableURL else { return false }
        return FileManager.default.isExecutableFile(atPath: executable.path)
    }

    func link(for action: TinycastAction) -> URL? {
        URL(string: "\(scheme)://\(action.rawValue)")
    }

    func matches(_ runningURL: URL?) -> Bool {
        guard let runningURL else { return false }
        return runningURL.resolvingSymlinksInPath().standardizedFileURL.path
            == applicationURL.resolvingSymlinksInPath().standardizedFileURL.path
    }
}

enum TinycastIntegration {
    private static let embedded: TinycastTarget? = {
        guard let id = Bundle.main.bundleIdentifier else { return nil }
        let target = TinycastTarget.embedded(in: Bundle.main.bundleURL, hostID: id)
        return target.isInstalled ? target : nil
    }()

    private static var destination: TinycastTarget? {
        if let embedded { return embedded }
        guard let url = InstalledApps.url(for: TinycastTarget.sonomaID) else { return nil }
        let target = TinycastTarget.sonoma(at: url)
        return target.isInstalled ? target : nil
    }

    private static var selected: Bool {
        AppFeature.commandBar.isAvailable && UserDefaults.standard.bool(forKey: DefaultsKey.commandBarTinycastEnabled)
    }

    static var isAvailable: Bool { destination != nil }
    static var isEnabled: Bool { selected && isAvailable }

    static func open(_ action: TinycastAction) {
        // The bar can be uninstalled while the previous panel is closing.
        guard selected else { return }
        guard let target = destination, let link = target.link(for: action) else {
            showFailure()
            return
        }
        let configuration = NSWorkspace.OpenConfiguration()
        configuration.activates = false
        NSWorkspace.shared.open([link], withApplicationAt: target.applicationURL, configuration: configuration) { app, error in
            DispatchQueue.main.async {
                guard selected else {
                    stopEmbedded()
                    return
                }
                if error != nil || app == nil { showFailure() }
            }
        }
    }

    private static func showFailure() {
        QuickToolHUD.show(icon: "exclamationmark.triangle", message: TinycastStrings(L10n.shared.language).failed)
    }

    static func stopIfDisabled() {
        if !selected { stopEmbedded() }
    }

    /// Only the helper inside this particular installation belongs to the host.
    /// A normal quit lets Tinycast save notes and release its own shortcuts.
    static func stopEmbedded() {
        guard let embedded else { return }
        for app in NSRunningApplication.runningApplications(withBundleIdentifier: embedded.bundleID)
        where embedded.matches(app.bundleURL) {
            app.terminate()
        }
    }
}
