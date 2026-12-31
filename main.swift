// A banner that says a Claude Code session has finished. Clicking it brings Claude to the front.
//
//   open -g -n "Done Banner.app" --args <text> <id>
//
// When a banner is clicked, macOS launches this app again with no arguments.
// No network access, no shell commands.
import AppKit
import UserNotifications

final class Banner: NSObject, NSApplicationDelegate, UNUserNotificationCenterDelegate {
    let center = UNUserNotificationCenter.current()
    let args = Array(CommandLine.arguments.dropFirst())

    func applicationWillFinishLaunching(_ note: Notification) {
        center.delegate = self
    }

    func applicationDidFinishLaunching(_ note: Notification) {
        if let body = args.first {
            show(body, id: args.count > 1 ? args[1] : UUID().uuidString)
        } else {
            showClaude()
        }
    }

    // A newer banner with the same id replaces the older one.
    func show(_ body: String, id: String) {
        center.requestAuthorization(options: [.alert, .sound]) { granted, _ in
            guard granted else { exit(1) }
            let content = UNMutableNotificationContent()
            content.title = "Claude Code"
            content.body = body
            content.sound = .default
            self.center.add(UNNotificationRequest(identifier: id, content: content, trigger: nil)) { error in
                if error != nil { exit(1) }
                self.quitSoon()
            }
        }
    }

    // Clicked while this app was still running.
    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                didReceive response: UNNotificationResponse,
                                withCompletionHandler done: @escaping () -> Void) {
        showClaude()
        done()
    }

    func showClaude() {
        if let claude = NSWorkspace.shared.urlForApplication(withBundleIdentifier: "com.anthropic.claudefordesktop") {
            NSWorkspace.shared.openApplication(at: claude, configuration: NSWorkspace.OpenConfiguration())
        }
        quitSoon()
    }

    // Quitting at once makes macOS report that the app can't be opened (error -609).
    func quitSoon() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) { exit(0) }
    }
}

let app = NSApplication.shared
let banner = Banner()
app.delegate = banner
app.setActivationPolicy(.accessory)
app.run()
