# Trajectory Trainer — Physics 1 Simulation Project

## Project overview

**Trajectory Trainer** is a first-person, 3D aim-training game using abstract glowing practice targets. The player completes a 30-shot challenge and tries to hit each target by aiming above it to account for projectile drop. The game records score, accuracy, streak, flight time, drop, and travel distance.

## Physics concepts

The mouse sets a launch direction. The practice round travels at a chosen initial speed `v` and experiences constant gravitational acceleration `g` downward. Air resistance is ignored.

For horizontal and vertical launch-velocity components `vₓ` and `vᵧ`:

- `x(t) = x₀ + vₓt`
- `y(t) = y₀ + vᵧt − ½gt²`
- Vertical drop relative to a straight-line path: `Δy = ½gt²`

The game calculates the time required to reach the target plane from the horizontal distance and the projectile’s forward velocity. It then calculates where the round crosses that plane, including its gravitational drop. The shot counts as a hit when that point lands within the target’s radius.

## How to play

1. Set practice-round speed, gravity, and target distance.
2. Select **Start 30-shot run**.
3. Move the crosshair to aim, then click or tap to fire.
4. Aim above each target to compensate for gravity. Longer distance, lower speed, or stronger gravity increases drop.
5. Review your score, accuracy, streak, flight time, and drop. Select **Reset** to start over.

## Algorithm

1. Convert the mouse position into a 3D launch direction.
2. Calculate time to the target plane using forward velocity.
3. Calculate projectile position at that time, applying `−½gt²` to vertical position.
4. Compare the impact position with active target positions.
5. Animate the practice round along the calculated ballistic path and update score and accuracy.

## Implementation and presentation

The game uses HTML and JavaScript with Three.js for real-time 3D rendering. Three.js is loaded from jsDelivr, so an internet connection is required. On Windows, double-click `start-game.bat` to open it through a small local server using built-in PowerShell. Keep the terminal window open while presenting; press Ctrl+C when finished. A hosted static page can also be opened directly in a browser.

The visual style is inspired by aim-training games, but the arena, interface, and targets are original. The targets are abstract practice plates. The physics model assumes a fixed speed, constant gravity, and no air resistance.

## Learning objectives covered

- Analyze motion in two dimensions.
- Apply constant-acceleration equations to projectile motion.
- Predict how gravity and travel time affect projectile drop.
- Use a simulation to compare predictions with observed results.

