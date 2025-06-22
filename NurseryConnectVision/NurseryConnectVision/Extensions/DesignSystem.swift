//
//  DesignSystem.swift
//  NurseryConnectVision
//
//  SE4020 Assignment 2 — Part B
//  Bamunusinghe S A N | IT22515612
//

import SwiftUI

// MARK: - Color Design System

extension Color {
    static let nurseryTeal = Color(red: 0.31, green: 0.80, blue: 0.77)
    static let nurseryAmber = Color(red: 1.0, green: 0.70, blue: 0.28)
    static let nurseryRed = Color(red: 1.0, green: 0.42, blue: 0.42)
    static let nurseryGreen = Color(red: 0.66, green: 0.90, blue: 0.81)
}

extension UIColor {
    static let nurseryTeal = UIColor(red: 0.31, green: 0.80, blue: 0.77, alpha: 1.0)
    static let nurseryAmber = UIColor(red: 1.0, green: 0.70, blue: 0.28, alpha: 1.0)
    static let nurseryRed = UIColor(red: 1.0, green: 0.42, blue: 0.42, alpha: 1.0)
    static let nurseryGreen = UIColor(red: 0.66, green: 0.90, blue: 0.81, alpha: 1.0)
}

// MARK: - GlassCard ViewModifier

struct GlassCard: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding()
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
            .hoverEffect()
    }
}

// MARK: - View Extension

extension View {
    func glassCard() -> some View {
        modifier(GlassCard())
    }
}

// MARK: - SpatialButtonStyle

struct SpatialButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
            .background(
                Color.nurseryTeal.opacity(configuration.isPressed ? 0.6 : 0.8),
                in: RoundedRectangle(cornerRadius: 12)
            )
            .foregroundStyle(.white)
            .scaleEffect(configuration.isPressed ? 0.96 : 1.0)
            .animation(.easeInOut(duration: 0.15), value: configuration.isPressed)
            .hoverEffect()
    }
}
