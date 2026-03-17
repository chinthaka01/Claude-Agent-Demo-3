//
//  LauncherView.swift
//  Claude Agent Demo 3
//

import SwiftUI

/// The arrow launcher displayed at the bottom of the game screen.
struct LauncherView: View {
    var isAiming: Bool
    var aimAngle: Double

    var body: some View {
        VStack(spacing: 2) {
            Image(systemName: "arrow.up")
                .font(.title)
                .bold()
                .foregroundStyle(.white)
                .rotationEffect(.radians(isAiming ? aimAngle : 0))

            RoundedRectangle(cornerRadius: 6)
                .fill(.brown.gradient)
                .frame(width: 50, height: 14)
        }
    }
}
