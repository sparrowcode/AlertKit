#if canImport(UIKit)

import SwiftUI

extension View {
    
    public func alert(isPresent: Binding<Bool>, view: AlertViewProtocol, completion: (() -> Void)? = nil) -> some View {
        // Body can be evaluated many times while presented: show the view only once.
        let isOnScreen = (view as? UIView)?.superview != nil
        if isPresent.wrappedValue, !isOnScreen, let window = AlertPresenter.keyWindow {
            view.present(on: window) {
                isPresent.wrappedValue = false
                completion?()
            }
        }
        return self
    }
}

#endif
