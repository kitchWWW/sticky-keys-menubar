import AppKit

final class AppDelegate: NSObject, NSApplicationDelegate {
    private var statusItem: NSStatusItem!

    func applicationDidFinishLaunching(_ notification: Notification) {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        if let button = statusItem.button {
            button.image = Self.makeIcon()
        }
        let menu = NSMenu()
        menu.addItem(NSMenuItem(title: "Restart Sticky Keys", action: #selector(restartStickyKeys), keyEquivalent: ""))
        menu.addItem(.separator())
        menu.addItem(NSMenuItem(title: "View on GitHub", action: #selector(openGitHub), keyEquivalent: ""))
        menu.addItem(NSMenuItem(title: "Quit", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q"))
        for item in menu.items { item.target = item.action == #selector(NSApplication.terminate(_:)) ? nil : self }
        statusItem.menu = menu
    }

    /// Loads icon.png (rendered by render_icon.swift, or hand-edited) as a 20x18 pt template image.
    private static func makeIcon() -> NSImage {
        guard let url = Bundle.main.url(forResource: "icon", withExtension: "png"),
              let image = NSImage(contentsOf: url) else {
            return NSImage(systemSymbolName: "shift", accessibilityDescription: "Restart Sticky Keys")!
        }
        image.size = NSSize(width: 20, height: 18)
        image.isTemplate = true
        image.accessibilityDescription = "Restart Sticky Keys"
        return image
    }

    @objc private func openGitHub() {
        NSWorkspace.shared.open(URL(string: "https://github.com/kitchWWW/sticky-keys-menubar")!)
    }

    @objc private func restartStickyKeys() {
        let task = Process()
        task.executableURL = URL(fileURLWithPath: "/usr/bin/killall")
        task.arguments = ["universalaccessd"]
        try? task.run()
        task.waitUntilExit()
    }
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.accessory)
app.run()
