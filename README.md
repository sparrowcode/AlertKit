# AlertKit

Popups from Apple Music and App Store feedback with `Done`, `Error`, `Heart` and spinner icons. One call for iOS, visionOS and macOS. On Mac it shows a system `NSAlert` sheet.

![AlertKit](https://cdn.sparrowcode.io/github/alertkit/v5/preview-v1_2.png)

## Installation

In Xcode: File → Add Package Dependencies → paste URL:

```
https://github.com/sparrowcode/AlertKit
```

iOS 15+, macOS 12+, visionOS 1+.

## Usage

```swift
AlertKitAPI.present(
    title: "Added to Library",
    icon: .done,
    haptic: .success
)
```

### Style

```swift
// Default is .iOS17AppleMusic on iOS and visionOS, .macOSAlert on Mac
AlertKitAPI.present(title: "Added to Library", icon: .done, style: .iOS16AppleMusic)
```

### Customisation

```swift
// iOS and visionOS: change fonts, colors and timing on the view
let alertView = AlertAppleMusic17View(title: "Added to Library", icon: .done)
alertView.titleLabel?.font = .systemFont(ofSize: 21)
alertView.duration = 3
alertView.present(on: view)
```

### SwiftUI

```swift
VStack {}
    .alert(isPresent: $alertPresented, view: alertView)
```

### Dismiss

```swift
alertView.dismiss()

// All presented alerts
AlertKitAPI.dismissAllAlerts()
```
