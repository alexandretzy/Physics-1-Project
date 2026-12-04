# Trajectory Trainer
## Physics 1 Simulation Project Report

**Course:** Physics 1 — Mechanics  
**Group:** [Group name/number]  
**Section:** [Section]  
**Presentation date:** [Date]

> Complete the bracketed group details and the actual-run results table before submitting. This report includes the proposal information requested by the assignment; the proposal itself should be submitted before program development when following the required sequence.

## 1. Project proposal

| Proposal item | Description |
|---|---|
| **Title** | **Trajectory Trainer** |
| **Physics concept** | Two-dimensional projectile motion under constant gravitational acceleration |
| **Programming tools** | HTML and JavaScript, with Three.js for the interactive 3D WebGL scene |
| **Design** | A first-person target-training simulation. The player aims at abstract practice targets and fires a simulated projectile. Speed, gravity, and target distance are adjustable. The program calculates the projectile’s position at the target plane, animates the shot, and tracks score and accuracy. |

### Proposal summary

Trajectory Trainer demonstrates how a projectile’s initial direction, speed, travel time, and gravitational acceleration determine its impact point. Players complete a 30-shot practice run and change the launch settings to improve their aim. The visual style is inspired by aim-training games, but the arena, interface, and targets are original and use abstract paper-like practice plates.

## 2. Objectives and scope

The project addresses these Physics 1 and programming objectives:

1. Demonstrate two-dimensional motion and constant gravitational acceleration.
2. Use equations and an algorithm to calculate flight time, vertical drop, and impact position.
3. Present the calculation through an interactive 3D animation.
4. Encourage prediction and problem-solving by asking the player to compensate for gravity’s drop.

The project covers **projectile motion**. It does not model air resistance, changing projectile speed, or moving targets.

## 3. Physics background

The crosshair determines the projectile’s launch direction. Let the normalized direction vector be \(\mathbf{d}=(d_x,d_y,d_z)\), the muzzle position be \(\mathbf{r}_0=(x_0,y_0,z_0)\), launch speed be \(v\), and gravitational acceleration be \(g\) downward.

The initial velocity components are:

- \(v_x=vd_x\)
- \(v_y=vd_y\)
- \(v_z=vd_z\)

With the scene’s vertical axis pointing upward, the ideal projectile position is:

- \(x(t)=x_0+v_xt\)
- \(y(t)=y_0+v_yt-\frac{1}{2}gt^2\)
- \(z(t)=z_0+v_zt\)

The target plane is a selected depth \(D\) in front of the muzzle. Since the camera looks down the negative z-axis, the time to that plane is:

\[
t=\frac{D}{|v_z|}=\frac{D}{v|d_z|}
\]

The vertical drop relative to the straight-line path is:

\[
\Delta y=\frac{1}{2}gt^2
\]

The program counts a hit when the impact point is within **0.84 m** of an active target center in the x-y plane. These equations assume constant speed components apart from the vertical change caused by gravity and ignore air resistance.

### Example prediction

This is a **calculated example**, not a result recorded from a gameplay run. For a horizontal launch direction, a speed of 55 m/s, target distance of 28 m, and gravity of 9.8 m/s²:

\[
t=\frac{28}{55}=0.509\text{ s}
\]

\[
\Delta y=\frac{1}{2}(9.8)(0.509)^2\approx1.27\text{ m}
\]

The round travels 28 m downrange and drops about 1.27 m below its initial straight-line direction. To reach the center of a target at that location, the player must aim above the center to compensate for the drop.

## 4. Simulation design and user interaction

The game opens in a first-person 3D training bay with three active circular targets. The player can:

- Set practice-round speed from 35 to 80 m/s.
- Set gravitational acceleration from 3.0 to 15.0 m/s².
- Set target distance from 16 to 34 m.
- Aim with the mouse or touchscreen and fire during a 30-shot run.

Each target that is hit disappears briefly and respawns at another position. The interface displays score, accuracy, streak, shot count, flight time, gravity drop, and travel distance. The game is browser-based; its 3D scene is rendered with Three.js/WebGL.

## 5. Algorithm

For each shot, the program:

1. Converts the pointer location into a normalized 3D launch direction.
2. Gets the projectile’s muzzle position and the selected target-plane depth.
3. Calculates flight time from target distance and forward velocity.
4. Calculates the impact coordinates using constant-velocity motion in x and z and constant gravitational acceleration in y.
5. Checks the impact point against the active target centers.
6. Animates the projectile along the calculated path.
7. Updates the hit count, accuracy, streak, score, and shot statistics.

## 6. Results

The theoretical example above predicts a 1.27 m drop for a horizontal 55 m/s shot over 28 m. During the presentation, run the 30-shot challenge and record the values shown by the simulation below. Do not report placeholder values as observed results.

| Run setting/result | Value from your run |
|---|---|
| Practice-round speed | [ m/s ] |
| Gravity | [ m/s² ] |
| Target distance | [ m ] |
| Shots taken | [ / 30 ] |
| Hits | [ ] |
| Accuracy | [ % ] |
| Flight time and drop for one selected shot | [ s, m ] |

### Demonstration plan

1. Show the initial 3D training scene and explain the controls.
2. Predict how a change in speed or target distance will affect drop.
3. Fire a few shots, adjust aim above a target, and explain the hit or miss using the calculated trajectory.
4. Finish the run and show the score and accuracy.

This live demonstration satisfies the assignment’s screenshot-or-demonstration requirement. If screenshots are required for the written submission, capture the initial scene and a completed result screen from your group’s own run and add them here.

## 7. Group roles

Fill in the names and confirm roles with the group. A person may take more than one role if the group is small.

| Role | Group member | Responsibility |
|---|---|---|
| Researcher | [Name] | Check the physics equations, units, and model assumptions. |
| Programmer | [Name] | Maintain the HTML/JavaScript simulation and interaction. |
| Documenter | [Name] | Complete this report and record actual run results/screenshots. |
| Presenter | [Name] | Lead the demonstration and explain the physics. |

## 8. Limitations and possible improvements

### Limitations

- Air resistance is not included, so the simulated round does not slow down in flight.
- Gravity is constant and acts only in the vertical direction.
- The targets are fixed at the target plane until hit; target motion is not simulated.
- The 3D scene is a visual presentation of a projectile calculation, not a detailed model of a real launcher or projectile.
- The game uses an idealized constant launch speed and simplified target-hit radius.

### Possible improvements

- Add air resistance and compare its effect with the ideal trajectory.
- Add moving targets or obstacles.
- Display the velocity vector and full trajectory curve before and after each shot.
- Add saved run summaries so groups can compare settings and hit rates.

## 9. Running the project

1. Download and extract the repository, or clone it from GitHub.
2. On Windows, double-click `start-game.bat`. Keep the PowerShell window open while playing and press Ctrl+C to stop the server.
3. On macOS or Linux, start a local server in the project folder with `python3 -m http.server 8788`, then open `http://localhost:8788`.
4. Keep an internet connection available because Three.js is loaded from jsDelivr.

## 10. Conclusion

Trajectory Trainer demonstrates how initial direction, speed, target distance, and gravity combine to determine a projectile’s impact point. By changing settings, observing the drop, and correcting aim, players use a computational model to explore two-dimensional motion. The model is intentionally simplified, and its assumptions should be included when interpreting the results.

