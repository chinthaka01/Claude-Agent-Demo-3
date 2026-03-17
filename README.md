# Balloon Pop

A SwiftUI balloon-popping game for iOS 18+.

## Gameplay

Colorful balloons fall from the top of the screen. Aim and shoot arrows to pop them before they reach the bottom.

- **Aim**: Drag anywhere on the screen to aim the arrow launcher.
- **Shoot**: Release to fire the arrow in the aimed direction.
- **Score**: Each popped balloon earns one point.
- **Game over**: The game ends after 20 balloons are missed.

Only one arrow can be in flight at a time.

## Project Structure

```
Claude Agent Demo 3/
├── Claude_Agent_Demo_3App.swift   # App entry point
├── ContentView.swift              # Root view
├── GameView.swift                 # Main game screen with gesture handling
├── GameViewModel.swift            # Game logic: spawning, movement, collisions
├── Balloon.swift                  # Balloon model
├── Arrow.swift                    # Arrow model
├── BalloonView.swift              # Balloon rendering
├── ArrowView.swift                # Arrow rendering
├── BalloonsLayer.swift            # Layer that renders all balloons
├── ArrowsLayer.swift              # Layer that renders all arrows
├── AimLineView.swift              # Dashed aim line
├── LauncherView.swift             # Arrow launcher at screen bottom
├── GameHUDView.swift              # Score and missed count display
├── GameOverView.swift             # Game over overlay with replay
├── Triangle.swift                 # Triangle shape
├── ArrowHead.swift                # Arrowhead shape
└── FletchingFeather.swift         # Arrow fletching shape
```

## Requirements

- iOS 18.0+
- Xcode 16+
- Swift 6.2+

## Architecture

- **SwiftUI** views with `@Observable` view model (`GameViewModel`)
- Game loop and spawn timer driven by `Task` with `async`/`await`
- Collision detection using distance-based circle intersection
- No third-party dependencies
