//
//  GameViewModel.swift
//  Claude Agent Demo 3
//

import SwiftUI

/// Drives balloon-popping game logic: spawning, movement, aiming, firing, and collision detection.
@MainActor @Observable
final class GameViewModel {

    // MARK: - Game state

    var balloons: [Balloon] = []
    var arrows: [Arrow] = []
    var score: Int = 0
    var aimAngle: Double = 0 // radians offset from vertical
    var isAiming = false
    var gameSize: CGSize = .zero
    var isGameOver = false
    var missedCount = 0

    /// The position where the player is currently dragging (used to draw the aim line).
    var aimTarget: CGPoint?

    // MARK: - Internal timers

    private var gameTimer: Task<Void, Never>?
    private var spawnTimer: Task<Void, Never>?

    /// The x-position of the arrow launcher (bottom-center).
    var launcherX: Double { gameSize.width / 2 }
    /// The y-position of the arrow launcher.
    var launcherY: Double { gameSize.height - 60 }

    let maxMissed = 20

    // MARK: - Lifecycle

    func startGame() {
        stopGame()
        balloons = []
        arrows = []
        score = 0
        missedCount = 0
        isGameOver = false

        // Game loop at ~60 fps
        gameTimer = Task {
            while !Task.isCancelled {
                tick()
                try? await Task.sleep(for: .milliseconds(16))
            }
        }

        // Spawn a new balloon periodically
        spawnTimer = Task {
            while !Task.isCancelled {
                spawnBalloon()
                let delay = Int.random(in: 400...900)
                try? await Task.sleep(for: .milliseconds(delay))
            }
        }
    }

    func stopGame() {
        gameTimer?.cancel()
        spawnTimer?.cancel()
        gameTimer = nil
        spawnTimer = nil
    }

    // MARK: - Aiming

    /// Call when the player begins a drag gesture from the launcher area.
    func beginAim(at point: CGPoint) {
        guard arrows.isEmpty else { return } // only one arrow at a time
        isAiming = true
        updateAim(at: point)
    }

    /// Update the aim direction as the player drags.
    func updateAim(at point: CGPoint) {
        guard isAiming else { return }
        aimTarget = point
        let dx = point.x - launcherX
        let dy = launcherY - point.y // invert because y grows downward
        aimAngle = atan2(dx, dy) // angle from vertical
        // Clamp to roughly ±80°
        aimAngle = min(max(aimAngle, -.pi * 0.44), .pi * 0.44)
    }

    /// Fire the arrow when the player releases.
    func releaseArrow() {
        guard isAiming else { return }
        isAiming = false
        aimTarget = nil

        let arrow = Arrow(
            x: launcherX,
            y: launcherY,
            angle: aimAngle
        )
        arrows.append(arrow)
    }

    // MARK: - Game loop

    private func tick() {
        guard !isGameOver else { return }
        moveBalloons()
        moveArrows()
        checkCollisions()
        removeOffScreenEntities()
    }

    private func spawnBalloon() {
        guard gameSize.width > 0, !isGameOver else { return }
        let color = Balloon.availableColors.randomElement() ?? .red
        let padding = Balloon.radius + 8
        let x = Double.random(in: padding...(gameSize.width - padding))
        let balloon = Balloon(
            color: color,
            x: x,
            y: -Balloon.radius,
            driftSpeed: Double.random(in: -0.5...0.5),
            fallSpeed: Double.random(in: 1.5...3.0)
        )
        balloons.append(balloon)
    }

    private func moveBalloons() {
        for i in balloons.indices {
            guard !balloons[i].isPopped else { continue }
            balloons[i].y += balloons[i].fallSpeed
            balloons[i].x += balloons[i].driftSpeed
            // Bounce off horizontal edges
            if balloons[i].x < Balloon.radius || balloons[i].x > gameSize.width - Balloon.radius {
                balloons[i].driftSpeed *= -1
            }
        }
    }

    private func moveArrows() {
        for i in arrows.indices where arrows[i].isFlying {
            arrows[i].x += sin(arrows[i].angle) * arrows[i].speed
            arrows[i].y -= cos(arrows[i].angle) * arrows[i].speed
        }
    }

    private func checkCollisions() {
        for ai in arrows.indices where arrows[ai].isFlying {
            for bi in balloons.indices where !balloons[bi].isPopped {
                let dx = arrows[ai].x - balloons[bi].x
                let dy = arrows[ai].y - balloons[bi].y
                let dist = sqrt(dx * dx + dy * dy)
                if dist < Balloon.radius + 6 {
                    // Hit!
                    balloons[bi].isPopped = true
                    balloons[bi].popScale = 1.5
                    arrows[ai].isFlying = false
                    score += 1
                    return // one balloon per arrow
                }
            }
        }
    }

    private func removeOffScreenEntities() {
        // Remove arrows that left the screen
        arrows.removeAll { !$0.isFlying || $0.y < -20 || $0.x < -20 || $0.x > gameSize.width + 20 }

        // Count balloons that fell past the bottom
        missedCount += balloons.count { !$0.isPopped && $0.y > gameSize.height + Balloon.radius }

        // Remove off-screen or popped balloons (after brief pop animation delay)
        balloons.removeAll { balloon in
            if balloon.isPopped { return true }
            return balloon.y > gameSize.height + Balloon.radius
        }

        if missedCount >= maxMissed {
            isGameOver = true
            stopGame()
        }
    }
}
