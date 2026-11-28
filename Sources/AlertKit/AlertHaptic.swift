#if canImport(UIKit)
import UIKit
#elseif os(macOS)
import AppKit
#endif

public enum AlertHaptic {
    
    case success
    case warning
    case error
    case none
    
    func impact() {
        #if os(iOS)
        let generator = UINotificationFeedbackGenerator()
        switch self {
        case .success:
            generator.notificationOccurred(UINotificationFeedbackGenerator.FeedbackType.success)
        case .warning:
            generator.notificationOccurred(UINotificationFeedbackGenerator.FeedbackType.warning)
        case .error:
            generator.notificationOccurred(UINotificationFeedbackGenerator.FeedbackType.error)
        case .none:
            break
        }
        #elseif os(macOS)
        // Mac has no notification haptics. Trackpad gives a tap only for an alignment-style feedback.
        guard self != .none else { return }
        NSHapticFeedbackManager.defaultPerformer.perform(.generic, performanceTime: .now)
        #endif
    }
}
