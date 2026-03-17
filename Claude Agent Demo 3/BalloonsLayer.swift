//
//  BalloonsLayer.swift
//  Claude Agent Demo 3
//

import SwiftUI

/// Renders all active (non-popped) balloons in the game area.
struct BalloonsLayer: View {
    var balloons: [Balloon]

    var body: some View {
        ForEach(balloons) { balloon in
            BalloonView(balloon: balloon)
                .position(x: balloon.x, y: balloon.y)
                .opacity(balloon.isPopped ? 0 : 1)
        }
    }
}
