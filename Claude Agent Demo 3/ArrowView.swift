//
//  ArrowView.swift
//  Claude Agent Demo 3
//

import SwiftUI

/// Renders an arrow projectile pointing in its travel direction.
struct ArrowView: View {
    let arrow: Arrow

    var body: some View {
        // Arrow shape built from basic SwiftUI shapes
        VStack(spacing: 0) {
            // Arrowhead
            ArrowHead()
                .fill(.orange.gradient)
                .frame(width: 14, height: 16)

            // Shaft
            Rectangle()
                .fill(.brown)
                .frame(width: 4, height: 30)

            // Fletching
            HStack(spacing: 2) {
                FletchingFeather()
                    .fill(.red)
                    .frame(width: 8, height: 12)
                FletchingFeather()
                    .fill(.red)
                    .frame(width: 8, height: 12)
                    .scaleEffect(x: -1)
            }
        }
        .rotationEffect(.radians(arrow.angle))
    }
}
