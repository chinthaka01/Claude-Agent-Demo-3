//
//  BalloonView.swift
//  Claude Agent Demo 3
//

import SwiftUI

/// Renders a single balloon with a string and knot.
struct BalloonView: View {
    let balloon: Balloon

    var body: some View {
        VStack(spacing: 0) {
            // Balloon body
            ZStack {
                // Main balloon shape
                Ellipse()
                    .fill(balloon.color.gradient)
                    .frame(width: Balloon.radius * 2, height: Balloon.radius * 2.3)

                // Shine highlight
                Ellipse()
                    .fill(.white.opacity(0.3))
                    .frame(width: Balloon.radius * 0.6, height: Balloon.radius * 0.8)
                    .offset(x: -Balloon.radius * 0.3, y: -Balloon.radius * 0.4)
            }

            // Knot
            Triangle()
                .fill(balloon.color)
                .frame(width: 10, height: 8)

            // String
            Rectangle()
                .fill(.gray.opacity(0.6))
                .frame(width: 1, height: 16)
        }
        .scaleEffect(balloon.popScale)
    }
}
