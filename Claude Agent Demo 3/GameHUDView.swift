//
//  GameHUDView.swift
//  Claude Agent Demo 3
//

import SwiftUI

/// Displays the score and missed-balloon count at the top of the screen.
struct GameHUDView: View {
    var score: Int
    var missedCount: Int
    var maxMissed: Int

    var body: some View {
        VStack {
            HStack {
                Label("\(score)", systemImage: "target")
                    .font(.title2)
                    .bold()
                    .foregroundStyle(.white)
                    .padding(.horizontal)
                    .padding(.vertical, 6)
                    .background(.black.opacity(0.4), in: .capsule)
                    .accessibilityLabel("Score: \(score)")

                Spacer()

                Label("\(missedCount)/\(maxMissed)", systemImage: "xmark.circle")
                    .font(.title2)
                    .bold()
                    .foregroundStyle(.white)
                    .padding(.horizontal)
                    .padding(.vertical, 6)
                    .background(.red.opacity(0.5), in: .capsule)
                    .accessibilityLabel("Missed: \(missedCount) of \(maxMissed)")
            }
            .padding(.horizontal)
            .padding(.top, 8)

            Spacer()
        }
    }
}
