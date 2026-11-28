#if canImport(UIKit)

import UIKit

extension AlertHaptic {
    
    @MainActor
    func impact() {
        #if os(iOS)
        let generator = UINotificationFeedbackGenerator()
        switch self {
        case .success:
            generator.notificationOccurred(.success)
        case .warning:
            generator.notificationOccurred(.warning)
        case .error:
            generator.notificationOccurred(.error)
        case .none:
            break
        }
        #endif
    }
}

#endif
