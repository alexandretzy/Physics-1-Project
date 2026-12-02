# Trajectory Trainer

A first-person 3D aim-training game for a Physics 1 projectile-motion project. Adjust practice-round speed, gravity, and target distance; aim above glowing paper targets to compensate for drop. Track score, accuracy, streak, flight time, and drop.

## Run locally on Windows

1. Download or clone this repository.
2. Double-click `start-game.bat`.
3. Keep the PowerShell window open while playing; press Ctrl+C there to stop the local server.

The game loads Three.js from jsDelivr, so an internet connection is required. The local launcher uses built-in Windows PowerShell; no build tools or package installation are needed.

## Physics model

The simulation assumes constant initial velocity, constant gravity, and no air resistance. It calculates the projectile position at the target plane with:

- `x(t) = x₀ + vₓt`
- `y(t) = y₀ + vᵧt − ½gt²`

See [project-report.md](project-report.md) for the equations, algorithm, assumptions, and presentation notes.
