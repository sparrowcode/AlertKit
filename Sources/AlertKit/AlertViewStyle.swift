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
    
    /// Default style of the current platform.
    public static var native: AlertViewStyle {
        #if os(macOS)
        return .macOSAlert
        #else
        return .iOS17AppleMusic
        #endif
    }
}
