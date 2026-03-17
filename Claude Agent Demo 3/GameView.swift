//
//  GameView.swift
//  Claude Agent Demo 3
//

import SwiftUI

/// The main game screen: sky background, falling balloons, aiming launcher, and score HUD.
struct GameView: View {
    @State private var viewModel = GameViewModel()
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        ZStack {
            // Sky gradient background
            LinearGradient(
                colors: [.cyan.opacity(0.3), .blue.opacity(0.15), .indigo.opacity(0.1)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            ZStack {
                BalloonsLayer(balloons: viewModel.balloons)

                ArrowsLayer(arrows: viewModel.arrows)

                if viewModel.isAiming {
                    AimLineView(
                        launcherX: viewModel.launcherX,
                        launcherY: viewModel.launcherY,
                        aimAngle: viewModel.aimAngle
                    )
                }

                LauncherView(
                    isAiming: viewModel.isAiming,
                    aimAngle: viewModel.aimAngle
                )
                .position(x: viewModel.launcherX, y: viewModel.launcherY)

                GameHUDView(
                    score: viewModel.score,
                    missedCount: viewModel.missedCount,
                    maxMissed: viewModel.maxMissed
                )
            }
            .onGeometryChange(for: CGSize.self) { proxy in
                proxy.size
            } action: { newSize in
                viewModel.gameSize = newSize
                if viewModel.balloons.isEmpty && !viewModel.isGameOver {
                    viewModel.startGame()
                }
            }
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { value in
                        if !viewModel.isAiming {
                            viewModel.beginAim(at: value.location)
                        } else {
                            viewModel.updateAim(at: value.location)
                        }
                    }
                    .onEnded { _ in
                        viewModel.releaseArrow()
                    }
            )
            .onDisappear {
                viewModel.stopGame()
            }

            if viewModel.isGameOver {
                GameOverView(score: viewModel.score) {
                    viewModel.startGame()
                }
            }
        }
        .animation(reduceMotion ? nil : .default, value: viewModel.isGameOver)
    }
}

#Preview {
    GameView()
}
