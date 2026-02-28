//
//  GlassEffects.swift
//  AppleGlass
//
//  Liquid Glass modifiers and container helpers.
//  See: docs/applying-liquid-glass-views.md and Apple's SwiftUI documentation.
//

import SwiftUI

// MARK: - Glass effect conveniences

extension View {

    /// Applies Liquid Glass with default regular style in a capsule shape.
    /// Use after layout/appearance modifiers. For multiple related views, wrap in `GlassEffectContainer`.
    @ViewBuilder
    public func glassEffect() -> some View {
        glassEffect(.regular, in: .capsule)
    }

    /// Applies Liquid Glass in a rectangle with the given corner radius.
    /// Prefer for larger or non-pill custom components.
    @ViewBuilder
    public func glassEffect(cornerRadius: CGFloat) -> some View {
        glassEffect(.regular, in: .rect(cornerRadius: cornerRadius))
    }

    /// Applies Liquid Glass with a tint and optional interactivity.
    /// Use for prominence or touch-responsive custom controls.
    @ViewBuilder
    public func glassEffect(tint: Color, interactive: Bool = false) -> some View {
        var effect = Glass.regular.tint(tint)
        if interactive {
            effect = effect.interactive()
        }
        glassEffect(effect, in: .capsule)
    }
}

// MARK: - Documentation and API alignment
//
// The actual SwiftUI APIs (glassEffect(_:in:), GlassEffectContainer, glassEffectUnion, glassEffectID,
// glassEffectTransition, Glass, etc.) are provided by the system in the latest SDKs.
// This file can be extended with:
// - Typealiases or re-exports if the module name differs
// - Convenience overloads that match the patterns in docs/applying-liquid-glass-views.md
// - Design-token constants (e.g. default corner radii, spacing) for a Tailwind-like workflow
//
// When building, ensure your deployment target and SDK support Liquid Glass APIs.
// Reference: https://developer.apple.com/documentation/SwiftUI/Applying-Liquid-Glass-to-custom-views
