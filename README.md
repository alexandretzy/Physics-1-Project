# Trajectory Trainer — Physics 1 Project

Trajectory Trainer is a browser-based 3D aiming game that demonstrates projectile motion. Adjust the practice-round speed, gravity, and target distance, then aim and fire at moving targets while compensating for gravity.

## Current game features

- **10 progressive levels:** target speed and the required hit goal increase as levels advance.
- **30-second rounds:** the on-screen timer and target counter show the current goal, such as `0 / 5`.
- **Moving targets:** targets appear at random positions across the playable range and move with level-specific patterns.
- **Level flow:** clearing a level shows a congratulations screen; the player chooses Continue before moving on. A failed level offers Try Again and Level Selection.
- **Saved progress:** completed levels are stored in the browser so they remain unlocked after closing or refreshing the game.
- **Physics controls and feedback:** change projectile speed, gravity, and target distance; view score, accuracy, flight time, gravity drop, and travel distance.
- **Updated presentation:** dark FIELDWORK green theme, smaller first-person gun model, responsive viewport layout, and no Full Screen button.

## Run on Windows

1. Open this project folder in VS Code, or open it in File Explorer.
2. In VS Code, choose **Terminal → New Terminal**. Make sure the terminal is in the folder containing `start-game.bat`.
3. Run:

   ```powershell
   .\start-game.bat
   ```

   You can also double-click `start-game.bat` in File Explorer.
4. The launcher starts the included PowerShell web server and should open the game in your browser at [http://127.0.0.1:8788](http://127.0.0.1:8788). If the browser does not open automatically, open that address yourself.
5. Keep the PowerShell window open while playing. Press **Ctrl+C** in that window when you are finished.

**Windows note:** `python3 -m http.server` requires Python, which may not be installed. Use `start-game.bat` on Windows instead. If port `8788` is already in use, check whether the game is already running at the address above; otherwise stop the earlier server window with **Ctrl+C** and run the launcher again.

## Run on macOS or Linux

If Python 3 is installed, open a terminal in the project folder and run:

```sh
python3 -m http.server 8788
```

Then open [http://localhost:8788](http://localhost:8788). Keep the terminal open while playing and press **Ctrl+C** to stop the server.

The project includes Three.js 0.187.0 locally in `vendor/three/`, and no online fonts or other runtime assets are required. After downloading or cloning the full project, you can play offline by starting the local server using the steps above. Do not open `index.html` directly as a file; use the local server so the browser can load the JavaScript module.

## How to play

1. Choose an unlocked level from the level map.
2. Adjust the practice-round speed, gravity, or target distance if desired.
3. Click **Start Level**.
4. Move the mouse to aim and click, or tap the screen, to fire. Aim above a target to compensate for gravity drop.
5. Hit the displayed target goal before the 30-second timer reaches zero. After a successful level, click **Continue** to return to the level map. If time expires, choose **Try Again** or **Level Selection**.

## Physics model

The game models ideal projectile motion with constant launch speed and constant downward gravitational acceleration. It ignores air resistance. For a launch direction with components `vₓ` and `vᵧ`:

- Horizontal position: `x(t) = x₀ + vₓt`
- Vertical position: `y(t) = y₀ + vᵧt − ½gt²`
- Gravity drop relative to the no-gravity path: `Δy = ½gt²`

The simulation calculates the projectile's travel time to the target distance, predicts its impact position, and checks whether it intersects a moving target. The crosshair sets the initial direction; aiming above the target compensates for the modeled drop.
