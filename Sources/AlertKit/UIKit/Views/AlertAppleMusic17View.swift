#if canImport(UIKit)

import UIKit
import SwiftUI

public class AlertAppleMusic17View: UIView, AlertViewProtocol, AlertViewInternalDismissProtocol {
    
    public var dismissByTap: Bool = true
    public var dismissInTime: Bool = true
    public var duration: TimeInterval = 1.5
    public var haptic: AlertHaptic? = nil
    
    public let titleLabel: UILabel?
    public let subtitleLabel: UILabel?
    public let iconView: UIView?
    
    public static var defaultContentColor = UIColor { trait in
        #if os(visionOS)
        return .label
        #else
        switch trait.userInterfaceStyle {
        case .dark: return UIColor(red: 127 / 255, green: 127 / 255, blue: 129 / 255, alpha: 1)
        default: return UIColor(red: 88 / 255, green: 87 / 255, blue: 88 / 255, alpha: 1)
        }
        #endif
    }
    
    private weak var viewForPresent: UIView?
    
    #if !os(visionOS)
    /// Fills the presenting view and gives its keyboard guide. The guide of `UIWindow` itself is not connected to the keyboard.
    private let keyboardView: UIView = {
        let view = UIView()
        view.isUserInteractionEnabled = false
        view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        return view
    }()
    #endif
    
    private var completion: (() -> Void)? = nil
    
    private lazy var backgroundView: UIView = {
        #if os(visionOS)
        let swiftUIView = VisionGlassBackgroundView(cornerRadius: 12)
        let host = UIHostingController(rootView: swiftUIView)
        let hostView = host.view ?? UIView()
        hostView.isUserInteractionEnabled = false
        return hostView
        #else
        let view = UIVisualEffectView(effect: UIBlurEffect(style: .systemMaterial))
        view.isUserInteractionEnabled = false
        return view
        #endif
    }()
    
    public init(title: String? = nil, subtitle: String? = nil, icon: AlertIcon? = nil) {
        
        if let title {
            let label = UILabel()
            label.font = UIFont.preferredFont(forTextStyle: .body, weight: .semibold, addPoints: -2)
            label.numberOfLines = 0
            let style = NSMutableParagraphStyle()
            style.lineSpacing = 3
            style.alignment = .left
            label.attributedText = NSAttributedString(string: title, attributes: [.paragraphStyle: style])
            titleLabel = label
        } else {
            self.titleLabel = nil
        }
        
        if let subtitle {
            let label = UILabel()
            label.font = UIFont.preferredFont(forTextStyle: .footnote)
            label.numberOfLines = 0
            let style = NSMutableParagraphStyle()
            style.lineSpacing = 2
            style.alignment = .left
            label.attributedText = NSAttributedString(string: subtitle, attributes: [.paragraphStyle: style])
            subtitleLabel = label
        } else {
            self.subtitleLabel = nil
        }
        
        if let icon {
            let view = icon.createView(lineThick: 3)
            self.iconView = view
        } else {
            self.iconView = nil
        }
        
        self.titleLabel?.textColor = Self.defaultContentColor
        self.subtitleLabel?.textColor = Self.defaultContentColor
        self.iconView?.tintColor = Self.defaultContentColor
        
        super.init(frame: .zero)
        
        preservesSuperviewLayoutMargins = false
        insetsLayoutMarginsFromSafeArea = false
        
        backgroundColor = .clear
        addSubview(backgroundView)
        
        if let titleLabel {
            addSubview(titleLabel)
        }
        if let subtitleLabel {
            addSubview(subtitleLabel)
        }
        
        if let iconView {
            addSubview(iconView)
        }
        
        if subtitleLabel == nil {
            layoutMargins = .init(top: 17, left: 15, bottom: 17, right: 15 + ((icon == nil) ? .zero : 3))
        } else {
            layoutMargins = .init(top: 15, left: 15, bottom: 15, right: 15 + ((icon == nil) ? .zero : 3))
        }
        
        layer.masksToBounds = true
        layer.cornerRadius = 14
        layer.cornerCurve = .continuous
        
        switch icon {
        case .spinnerSmall, .spinnerLarge:
            dismissInTime = false
            dismissByTap = false
        default:
            dismissInTime = true
            dismissByTap = true
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    public func present(on view: UIView, completion: (() -> Void)? = nil) {
        self.viewForPresent = view
        self.completion = completion
        view.addSubview(self)
        
        let size = sizeThatFits(.zero)
        translatesAutoresizingMaskIntoConstraints = false
        #if os(visionOS)
        let verticalConstraint = topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24)
        #else
        // Rests above the bottom safe area, and moves up only when the keyboard needs the space.
        keyboardView.frame = view.bounds
        view.insertSubview(keyboardView, belowSubview: self)
        bottomAnchor.constraint(lessThanOrEqualTo: keyboardView.keyboardLayoutGuide.topAnchor, constant: -16).isActive = true
        let verticalConstraint = bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -64)
        verticalConstraint.priority = .defaultHigh
        #endif
        NSLayoutConstraint.activate([
            widthAnchor.constraint(equalToConstant: size.width),
            heightAnchor.constraint(equalToConstant: size.height),
            centerXAnchor.constraint(equalTo: view.centerXAnchor),
            verticalConstraint
        ])
        // Places the view before the animation, so it doesn't fly in from the corner.
        view.layoutIfNeeded()
        
        if dismissByTap {
            addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(dismiss as () -> Void)))
        }
        
        AlertViewAnimator.present(self, iconView: iconView, haptic: haptic, dismissAfter: dismissInTime ? duration : nil) { [weak self] in
            self?.dismiss()
        }
    }
    
    #if !os(visionOS)
    public override func didMoveToSuperview() {
        super.didMoveToSuperview()
        if superview == nil {
            keyboardView.removeFromSuperview()
        }
    }
    #endif
    
    @objc public func dismiss() {
        dismiss(customCompletion: completion)
    }
    
    func dismiss(customCompletion: (() -> Void)?) {
        AlertViewAnimator.dismiss(self, completion: customCompletion)
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        guard self.transform == .identity else { return }
        backgroundView.frame = self.bounds
        layout(maxWidth: frame.width)
    }
    
    public override func sizeThatFits(_ size: CGSize) -> CGSize {
        layout(maxWidth: nil)
        
        let maxX = subviews.sorted(by: { $0.frame.maxX > $1.frame.maxX }).first?.frame.maxX ?? .zero
        let currentNeedWidth = maxX + layoutMargins.right
        
        let maxWidth = {
            if let viewForPresent {
                return min(viewForPresent.frame.width * 0.8, 270)
            } else {
                return 270
            }
        }()
        
        let usingWidth = min(currentNeedWidth, maxWidth)
        layout(maxWidth: usingWidth)
        let height = subtitleLabel?.frame.maxY ?? titleLabel?.frame.maxY ?? .zero
        return .init(width: usingWidth, height: height + layoutMargins.bottom)
    }
    
    private func layout(maxWidth: CGFloat?) {
        
        let spaceBetweenLabelAndIcon: CGFloat = 12
        let spaceBetweenTitleAndSubtitle: CGFloat = 4
        
        if let iconView {
            iconView.frame = .init(x: layoutMargins.left, y: .zero, width: 20, height: 20)
            let xPosition = iconView.frame.maxX + spaceBetweenLabelAndIcon
            if let maxWidth {
                let labelWidth = maxWidth - xPosition - layoutMargins.right
                titleLabel?.frame = .init(
                    x: xPosition,
                    y: layoutMargins.top,
                    width: labelWidth,
                    height: titleLabel?.frame.height ?? .zero
                )
                titleLabel?.sizeToFit()
                subtitleLabel?.frame = .init(
                    x: xPosition,
                    y: (titleLabel?.frame.maxY ?? layoutMargins.top) + spaceBetweenTitleAndSubtitle,
                    width: labelWidth,
                    height: subtitleLabel?.frame.height ?? .zero
                )
                subtitleLabel?.sizeToFit()
            } else {
                titleLabel?.sizeToFit()
                titleLabel?.frame.origin.x = xPosition
                titleLabel?.frame.origin.y = layoutMargins.top
                subtitleLabel?.sizeToFit()
                subtitleLabel?.frame.origin.x = xPosition
                subtitleLabel?.frame.origin.y = (titleLabel?.frame.maxY ?? layoutMargins.top) + spaceBetweenTitleAndSubtitle
            }
        } else {
            if let maxWidth {
                let labelWidth = maxWidth - layoutMargins.left - layoutMargins.right
                titleLabel?.frame = .init(
                    x: layoutMargins.left,
                    y: layoutMargins.top,
                    width: labelWidth,
                    height: titleLabel?.frame.height ?? .zero
                )
                titleLabel?.sizeToFit()
                subtitleLabel?.frame = .init(
                    x: layoutMargins.left,
                    y: (titleLabel?.frame.maxY ?? layoutMargins.top) + spaceBetweenTitleAndSubtitle,
                    width: labelWidth,
                    height: subtitleLabel?.frame.height ?? .zero
                )
                subtitleLabel?.sizeToFit()
            } else {
                titleLabel?.sizeToFit()
                titleLabel?.frame.origin.x = layoutMargins.left
                titleLabel?.frame.origin.y = layoutMargins.top
                subtitleLabel?.sizeToFit()
                subtitleLabel?.frame.origin.x = layoutMargins.left
                subtitleLabel?.frame.origin.y = (titleLabel?.frame.maxY ?? layoutMargins.top) + spaceBetweenTitleAndSubtitle
            }
        }
        
        iconView?.center.y = frame.height / 2
    }
    
    #if os(visionOS)
    struct VisionGlassBackgroundView: View {
        
        let cornerRadius: CGFloat
        
        var body: some View {
            ZStack {
                Color.clear
            }
            .glassBackgroundEffect(in: .rect(cornerRadius: cornerRadius))
            .opacity(0.4)
        }
    }
    #endif
}

#endif
