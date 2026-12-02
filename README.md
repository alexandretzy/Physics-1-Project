# Trajectory Trainer

A first-person 3D aim-training game for a Physics 1 projectile-motion project. Adjust practice-round speed, gravity, and target distance, then aim above glowing paper targets to compensate for projectile drop. The game tracks score, accuracy, streak, flight time, and drop.

## Step-by-step: run on Windows

1. Open the [Physics-1-Project repository](https://github.com/alexandretzy/Physics-1-Project).
2. Select **Code → Download ZIP**, then extract the ZIP file. If you already cloned the repository, open that folder instead.
3. Make sure the computer is connected to the internet. The page loads the Three.js 3D library from jsDelivr.
4. Open the extracted **Physics-1-Project** folder.
5. Double-click **start-game.bat**. A PowerShell window will open and your browser should open the game at [http://127.0.0.1:8788](http://127.0.0.1:8788).
6. Keep the PowerShell window open while you play or present. It runs the small local web server the browser needs to load the 3D game.
7. When you are finished, select the PowerShell window and press **Ctrl+C** to stop the server.

> If Windows asks whether to allow PowerShell to run, the launcher is the `serve.ps1` file included in this project. You can also start the server manually as described below.

## Run on macOS or Linux

1. Download and extract the repository, or clone it:
   ```sh
   git clone https://github.com/alexandretzy/Physics-1-Project.git
   cd Physics-1-Project
   ```
2. Open a terminal in the project folder.
3. Start a local web server:
   ```sh
   python3 -m http.server 8788
   ```
4. Open [http://localhost:8788](http://localhost:8788) in a browser.
5. Keep the terminal open while using the game. Press **Ctrl+C** in that terminal to stop the server.

Python 3 is needed for this method. If it is not installed, use a static web host such as GitHub Pages instead. The game still needs internet access to download Three.js from jsDelivr.

## Play the 30-shot challenge

1. Adjust **Practice-round speed**, **Gravity**, and **Target distance** in the settings panel.
2. Select **Start 30-shot run**.
3. Move your mouse to aim. Click or tap to fire a practice round.
4. Aim above each target to compensate for gravity. Greater target distance, lower speed, or stronger gravity causes more drop.
5. Watch your score, accuracy, streak, flight time, and drop. Select **Reset** to begin a new run.

## Physics model

The simulation uses constant initial velocity and constant gravitational acceleration, and ignores air resistance. It calculates projectile position at the target plane with:

- Horizontal motion: `x(t) = x₀ + vₓt`
- Vertical motion: `y(t) = y₀ + vᵧt − ½gt²`
- Vertical drop: `Δy = ½gt²`

The crosshair sets the launch direction. The game calculates the projectile's flight time and impact position at the target distance; a hit occurs when the impact point falls within a target's radius.

See [project-report.md](project-report.md) for the project overview, equations, algorithm, assumptions, and presentation suggestions.
