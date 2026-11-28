#if canImport(UIKit)

import UIKit

protocol AlertViewInternalDismissProtocol {
    
    func dismiss(customCompletion: (()->Void)?)
}

#endif
