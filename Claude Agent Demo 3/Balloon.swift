//
//  Balloon.swift
//  Claude Agent Demo 3
//

import SwiftUI

/// Represents a single balloon in the game.
struct Balloon: Identifiable {
    let id = UUID()
    let color: Color
    /// Horizontal position in points within the game area.
    var x: Double
    /// Vertical position in points from the top of the game area.
    var y: Double
    /// Horizontal drift speed (points per frame).
    var driftSpeed: Double
    /// Vertical fall speed (points per frame).
    var fallSpeed: Double
    /// Whether the balloon has been popped.
    var isPopped = false
    /// Scale used for the pop animation.
    var popScale: Double = 1.0

    static let radius: Double = 28

    static let availableColors: [Color] = [
        .red, .blue, .green, .orange, .purple, .pink, .yellow
    ]
}
