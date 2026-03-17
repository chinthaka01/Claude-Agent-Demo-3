//
//  GameOverView.swift
//  Claude Agent Demo 3
//

import SwiftUI

/// Overlay shown when the game ends, displaying the final score and a replay button.
struct GameOverView: View {
    var score: Int
    var onPlayAgain: () -> Void

    var body: some View {
        ZStack {
            Color.black.opacity(0.6)
                .ignoresSafeArea()

            VStack(spacing: 20) {
                Text("Game Over")
                    .font(.largeTitle)
                    .bold()
                    .foregroundStyle(.white)

                Text("Score: \(score)")
                    .font(.title)
                    .foregroundStyle(.white)

                Button("Play Again", systemImage: "arrow.counterclockwise", action: onPlayAgain)
                    .buttonStyle(.borderedProminent)
                    .tint(.orange)
                    .controlSize(.large)
            }
        }
    }
}
