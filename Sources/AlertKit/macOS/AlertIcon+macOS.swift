#if os(macOS)

import AppKit

public enum AlertIcon: Equatable {
    
    case done
    case error
    case heart
    case spinnerSmall
    case spinnerLarge
    
    case custom(_ image: NSImage)
    
    /// Image for `NSAlert.icon`. Spinners have no image: they go to the accessory view.
    var image: NSImage? {
        switch self {
        case .done: return Self.symbol("checkmark.circle.fill", color: .systemGreen)
        case .error: return Self.symbol("xmark.circle.fill", color: .systemRed)
        case .heart: return Self.symbol("heart.fill", color: .systemPink)
        case .spinnerSmall, .spinnerLarge: return nil
        case .custom(let image): return image
        }
    }
    
    var isSpinner: Bool {
        self == .spinnerSmall || self == .spinnerLarge
    }
    
    private static func symbol(_ name: String, color: NSColor) -> NSImage? {
        let image = NSImage(systemSymbolName: name, accessibilityDescription: nil)
        guard #available(macOS 12, *) else { return image }
        let configuration = NSImage.SymbolConfiguration(pointSize: 48, weight: .regular)
            .applying(.init(hierarchicalColor: color))
        return image?.withSymbolConfiguration(configuration)
    }
}

#endif
