#if canImport(UIKit)

import UIKit

@MainActor
public protocol AlertViewProtocol {
    
    func present(on view: UIView, completion: (() -> Void)?)
    func dismiss()
}

#endif
