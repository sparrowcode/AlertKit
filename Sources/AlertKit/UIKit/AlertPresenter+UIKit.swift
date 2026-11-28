#if canImport(UIKit)

import UIKit

extension AlertKitAPI {
    
    public static func present(view: AlertViewProtocol, completion: @escaping ()->Void = {}) {
        guard let window = AlertPresenter.keyWindow else { return }
        view.present(on: window, completion: completion)
    }
}

enum AlertPresenter {
    
    static var keyWindow: UIWindow? {
        UIApplication.shared.windows.filter({ $0.isKeyWindow }).first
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
        
        var alertViews: [AlertViewInternalDismissProtocol] = []
        
        for window in UIApplication.shared.windows {
            for view in window.subviews {
                if let view = view as? AlertViewInternalDismissProtocol {
                    alertViews.append(view)
                }
            }
        }
        
        if alertViews.isEmpty {
            completion?()
        } else {
            for (index, view) in alertViews.enumerated() {
                if index == .zero {
                    view.dismiss(customCompletion: {
                        completion?()
                    })
                } else {
                    view.dismiss(customCompletion: nil)
                }
            }
        }
    }
}

#endif
