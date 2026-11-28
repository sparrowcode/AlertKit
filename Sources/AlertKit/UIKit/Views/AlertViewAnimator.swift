#if canImport(UIKit)

import UIKit

/// Show and hide animation shared by the built-in alert views.
@MainActor
enum AlertViewAnimator {
    
    static let duration: TimeInterval = 0.2
    static let scale: CGFloat = 0.8
    
    /// Call after the view is sized and placed.
    static func present(_ view: UIView, iconView: UIView?, haptic: AlertHaptic?, dismissAfter delay: TimeInterval?, dismiss: @escaping @MainActor () -> Void) {
        view.alpha = 0
        view.transform = view.transform.scaledBy(x: scale, y: scale)
        haptic?.impact()
        
        UIView.animate(withDuration: duration, animations: {
            view.alpha = 1
            view.transform = .identity
        }, completion: { [weak view] _ in
            (iconView as? AlertIconAnimatable)?.animate()
            guard let delay else { return }
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                // Already dismissed manually, the original completion is not needed.
                guard let view, view.alpha != 0 else { return }
                dismiss()
            }
        })
    }
    
    static func dismiss(_ view: UIView, completion: (() -> Void)?) {
        UIView.animate(withDuration: duration, animations: {
            view.alpha = 0
            view.transform = view.transform.scaledBy(x: scale, y: scale)
        }, completion: { _ in
            view.removeFromSuperview()
            completion?()
        })
    }
}

#endif
