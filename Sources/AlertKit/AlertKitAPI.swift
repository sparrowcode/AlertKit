import Foundation

/// One entry point for every platform. Each platform draws the alert its own way:
/// `UIKit` shows the Apple Music style popup, `AppKit` shows a system `NSAlert` sheet.
@MainActor
public enum AlertKitAPI {
    
    public static func present(title: String? = nil, subtitle: String? = nil, icon: AlertIcon? = nil, style: AlertViewStyle = .native, haptic: AlertHaptic? = nil) {
        AlertPresenter.present(title: title, subtitle: subtitle, icon: icon, style: style, haptic: haptic)
    }
    
    /**
     Call only with this one `completion`. Completions of the dismissed alerts are not called.
     */
    public static func dismissAllAlerts(completion: (() -> Void)? = nil) {
        AlertPresenter.dismissAll(completion: completion)
    }
}
