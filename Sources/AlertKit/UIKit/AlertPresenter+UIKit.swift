#if canImport(UIKit)

import UIKit

extension AlertKitAPI {
    
    public static func present(view: AlertViewProtocol, completion: @escaping () -> Void = {}) {
        guard let window = AlertPresenter.keyWindow else { return }
        view.present(on: window, completion: completion)
    }
}

@MainActor
enum AlertPresenter {
    
    static var windows: [UIWindow] {
        UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .flatMap(\.windows)
    }
    
    static var keyWindow: UIWindow? {
        windows.first(where: \.isKeyWindow)
    }
    
    static func present(title: String?, subtitle: String?, icon: AlertIcon?, style: AlertViewStyle, haptic: AlertHaptic?) {
        guard let window = keyWindow else { return }
        switch style {
        #if os(iOS)
        case .iOS16AppleMusic:
            let view = AlertAppleMusic16View(title: title, subtitle: subtitle, icon: icon)
            view.haptic = haptic
            view.present(on: window)
        #endif
        case .iOS17AppleMusic:
            let view = AlertAppleMusic17View(title: title, subtitle: subtitle, icon: icon)
            view.haptic = haptic
            view.present(on: window)
        }
    }
    
    static func dismissAll(completion: (() -> Void)?) {
        let alertViews = windows.flatMap(\.subviews).compactMap { $0 as? AlertViewInternalDismissProtocol }
        guard let first = alertViews.first else {
            completion?()
            return
        }
        first.dismiss(customCompletion: completion)
        alertViews.dropFirst().forEach { $0.dismiss(customCompletion: nil) }
    }
}

#endif
