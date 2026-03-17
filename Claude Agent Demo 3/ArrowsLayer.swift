//
//  ArrowsLayer.swift
//  Claude Agent Demo 3
//

import SwiftUI

/// Renders all in-flight arrows.
struct ArrowsLayer: View {
    var arrows: [Arrow]

    var body: some View {
        ForEach(arrows) { arrow in
            ArrowView(arrow: arrow)
                .position(x: arrow.x, y: arrow.y)
        }
    }
}
