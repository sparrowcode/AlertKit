#if canImport(UIKit)

import SwiftUI

extension View {
    
    public func alert(isPresent: Binding<Bool>, view: AlertViewProtocol, completion: (() -> Void)? = nil) -> some View {
        if isPresent.wrappedValue, let window = AlertPresenter.keyWindow {
            view.present(on: window) {
                isPresent.wrappedValue = false
                completion?()
            }
        }
        return self
    }
}

#endif
