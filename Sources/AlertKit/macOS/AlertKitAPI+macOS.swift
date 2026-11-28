#if os(macOS)

import AppKit

/// On Mac the alert is a system `NSAlert` sheet: title, subtitle as informative text, icon and the system OK button.
public enum AlertKitAPI {
    
    private static var presentedAlerts: [(alert: NSAlert, window: NSWindow?)] = []
    
    public static func present(title: String? = nil, subtitle: String? = nil, icon: AlertIcon? = nil, style: AlertViewStyle, haptic: AlertHaptic? = nil) {
        switch style {
        case .macOSAlert:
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
            haptic?.impact()
            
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
    }
    
    /**
     Call only with this one `completion`. Internal ones is canceled.
     */
    public static func dismissAllAlerts(completion: (() -> Void)? = nil) {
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
    
    private static func remove(_ alert: NSAlert) {
        presentedAlerts.removeAll { $0.alert === alert }
    }
}

#endif
