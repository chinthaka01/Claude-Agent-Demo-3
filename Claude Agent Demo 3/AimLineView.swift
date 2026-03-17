//
//  AimLineView.swift
//  Claude Agent Demo 3
//

import SwiftUI

/// Draws a dashed aim line extending from the launcher in the current aim direction.
struct AimLineView: View {
    var launcherX: Double
    var launcherY: Double
    var aimAngle: Double

    private let lineLength: Double = 120

    var body: some View {
        let endX = launcherX + sin(aimAngle) * lineLength
        let endY = launcherY - cos(aimAngle) * lineLength

        Path { path in
            path.move(to: CGPoint(x: launcherX, y: launcherY))
            path.addLine(to: CGPoint(x: endX, y: endY))
        }
        .stroke(.white.opacity(0.7), style: StrokeStyle(lineWidth: 2, dash: [8, 6]))
    }
}
