#if os(macOS)

import AppKit

/// System `NSAlert` sheet: title, subtitle as informative text, icon and the system OK button.
@MainActor
enum AlertPresenter {
    
    private static var presentedAlerts: [(alert: NSAlert, window: NSWindow?)] = []
    
    static func present(title: String?, subtitle: String?, icon: AlertIcon?, style: AlertViewStyle, haptic: AlertHaptic?) {
        switch style {
        case .macOSAlert:
            let alert = makeAlert(title: title, subtitle: subtitle, icon: icon)
            haptic?.impact()
            show(alert)
        }
    }
    
    static func dismissAll(completion: (() -> Void)?) {
        let alerts = presentedAlerts
        presentedAlerts.removeAll()
        for (alert, window) in alerts {
            if let window {
                window.endSheet(alert.window)
            } else {
                NSApplication.shared.abortModal()
            }
        }
        completion?()
    }
    
    // MARK: - Private
    
    private static func makeAlert(title: String?, subtitle: String?, icon: AlertIcon?) -> NSAlert {
        let alert = NSAlert()
        alert.messageText = title ?? ""
        alert.informativeText = subtitle ?? ""
        if let image = icon?.image {
            alert.icon = image
        }
        if let icon, icon.isSpinner {
            let spinner = NSProgressIndicator()
            spinner.style = .spinning
            spinner.controlSize = icon == .spinnerLarge ? .regular : .small
            spinner.sizeToFit()
            spinner.startAnimation(nil)
            alert.accessoryView = spinner
        }
        return alert
    }
    
    /// Sheet on the key window. Without a window, an app-modal alert.
    private static func show(_ alert: NSAlert) {
        guard let window = NSApplication.shared.keyWindow ?? NSApplication.shared.mainWindow else {
            presentedAlerts.append((alert, nil))
            alert.runModal()
            remove(alert)
            return
        }
        presentedAlerts.append((alert, window))
        alert.beginSheetModal(for: window) { _ in
            remove(alert)
        }
    }
    
    private static func remove(_ alert: NSAlert) {
        presentedAlerts.removeAll { $0.alert === alert }
    }
}

#endif
