#if canImport(UIKit)

import UIKit

@MainActor
protocol AlertViewInternalDismissProtocol {
    
    func dismiss(customCompletion: (() -> Void)?)
}

#endif
