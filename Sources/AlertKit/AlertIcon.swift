#if canImport(UIKit)
import UIKit
public typealias AlertImage = UIImage
#elseif os(macOS)
import AppKit
public typealias AlertImage = NSImage
#endif

public enum AlertIcon: Equatable {
    
    case done
    case error
    case heart
    case spinnerSmall
    case spinnerLarge
    
    case custom(_ image: AlertImage)
}
