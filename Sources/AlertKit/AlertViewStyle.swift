import Foundation

public enum AlertViewStyle {
    
    #if os(iOS)
    case iOS16AppleMusic
    #endif
    
    #if os(iOS) || os(visionOS)
    case iOS17AppleMusic
    #endif
    
    #if os(macOS)
    /// System `NSAlert` as a sheet on the key window.
    case macOSAlert
    #endif
}
