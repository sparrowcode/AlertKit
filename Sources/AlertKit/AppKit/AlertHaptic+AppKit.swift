#if os(macOS)

import AppKit

extension AlertHaptic {
    
    /// Mac has no notification haptics: the trackpad gives one generic tap.
    @MainActor
    func impact() {
        guard self != .none else { return }
        NSHapticFeedbackManager.defaultPerformer.perform(.generic, performanceTime: .now)
    }
}

#endif
