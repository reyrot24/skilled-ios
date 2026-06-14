//
//  Button.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 29/05/2026.
//

import SwiftUI

/// Pixel Custom Button
///  - Parameters:
///   - title
///   - action: Void function that invocs the action of the button
///   - width
///   - variant: type of button, based upon the PixelButtonVariant enum:
///     - primary (bg: yellow, border: clear, text: black)
///     - secondary (bg: clear, border: white, text: white)
///     - danger (bg: red, border: red, text: red)
///   - isLoading: Bool that manages the loading states coming from the parent View (default false)
///   - isEnabled: Bool that checks if the button should be clickable or not (default false)
///

struct PixelButton<Label: View>: View {
    enum PixelButtonVariant {
        case primary
        case secondary
        case danger
        case custom
    }

    let action: () -> Void
    let label: () -> Label

    var width: CGFloat? = nil
    var variant: PixelButtonVariant = .primary
    var isLoading: Bool = false
    var isEnabled: Bool = true
    var customColor: Color? = nil

    init(
        width: CGFloat? = nil,
        variant: PixelButtonVariant = .primary,
        customColor: Color? = nil,
        isLoading: Bool = false,
        isEnabled: Bool = true,
        action: @escaping () -> Void,
        @ViewBuilder label: @escaping () -> Label,
    ) {
        self.width = width
        self.variant = variant
        self.customColor = customColor
        self.isLoading = isLoading
        self.isEnabled = isEnabled
        self.action = action
        self.label = label
    }

    var body: some View {
        Button(action: action) {
            label()
                .foregroundStyle(textColor)
                .font(.pixelBody)
        }
        .buttonStyle(GlassButtonStyle(tint: backgroundColor, width: width))
        .disabled(!isEnabled || isLoading)
        .opacity(isEnabled ? 1 : 0.5)
        .overlay(
            RoundedRectangle(cornerRadius: 4, style: .continuous)
                .strokeBorder(borderColor, lineWidth: 1.5)
                .opacity(isEnabled ? 1 : 0.5)
        )
    }
    
    // MARK: - Colors
        private var backgroundColor: Color {
            switch variant {
            case .primary:
                return .yellow
            case .secondary:
                return .clear
            case .danger:
                return .red.opacity(0.2)
            case .custom:
                return customColor!
            }
        }

        private var borderColor: Color {
            switch variant {
            case .primary:
                return .clear
            case .secondary:
                return .yellow
            case .danger:
                return .red
            case .custom:
                return .clear
            }
        }

        private var textColor: Color {
            switch variant {
            case .primary:
                return .black
            case .secondary:
                return .yellow
            case .danger:
                return .red
            case .custom:
                return .white
            }
        }
}

struct GlassButtonStyle: ButtonStyle {
    var tint: Color
    var width: CGFloat? = nil
    var height: CGFloat = 48

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame(maxWidth: width ?? .infinity, minHeight: height)
            .contentShape(RoundedRectangle(cornerRadius: 4, style: .continuous))
            
            .padding(.horizontal)

            .background(
                RoundedRectangle(cornerRadius: 4, style: .continuous)
                    .fill(tint.opacity(configuration.isPressed ? 0.85 : 0.9))
            )

            .overlay(
                RoundedRectangle(cornerRadius: 4, style: .continuous)
                    .strokeBorder(
                        tint.opacity(configuration.isPressed ? 0.6 : 0.3),
                        lineWidth: 1
                    )
            )

            .foregroundStyle(.white)

            .shadow(
                color: tint.opacity(configuration.isPressed ? 0.1 : 0.2),
                radius: configuration.isPressed ? 2 : 6,
                x: 0,
                y: 2
            )

            .scaleEffect(configuration.isPressed ? 0.98 : 1)

            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
            .allowsHitTesting(true)
    }
}
