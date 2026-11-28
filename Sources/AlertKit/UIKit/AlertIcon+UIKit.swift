#if canImport(UIKit)

import UIKit

extension AlertIcon {
    
    @MainActor
    func createView(lineThick: CGFloat) -> UIView {
        switch self {
        case .done: return AlertIconDoneView(lineThick: lineThick)
        case .error: return AlertIconErrorView(lineThick: lineThick)
        case .heart:
            let imageView = UIImageView(image: UIImage(systemName: "heart.fill"))
            imageView.contentMode = .scaleAspectFit
            return imageView
        case .spinnerSmall: return AlertSpinnerView(style: .medium)
        case .spinnerLarge: return AlertSpinnerView(style: .large)
        case .custom(let image):
            let imageView = UIImageView(image: image)
            imageView.contentMode = .scaleAspectFit
            return imageView
        }
    }
}

@MainActor
public protocol AlertIconAnimatable {

    func animate()
}

#endif
