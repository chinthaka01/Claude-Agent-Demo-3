//
//  Arrow.swift
//  Claude Agent Demo 3
//

import Foundation

/// Represents the arrow the player fires at balloons.
struct Arrow: Identifiable {
    let id = UUID()
    /// Current x position in the game coordinate space.
    var x: Double
    /// Current y position in the game coordinate space.
    var y: Double
    /// The angle (in radians) the arrow travels. 0 = straight up, negative = left, positive = right.
    var angle: Double
    /// Speed in points per frame.
    var speed: Double = 14
    /// Whether this arrow is currently in flight.
    var isFlying = true
}
