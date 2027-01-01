# Godot Learning Journey

My path from creating my first node to running a game on an Android phone, recorded one commit at a time. The repository holds three mini projects built by following tutorials, plus the practice scenes I started with.

## Projects

### 1. Frogger
[`Clear Code Tutorial/frogger-game`](Clear%20Code%20Tutorial/frogger-game)

Cross a busy city street without getting hit, and reach the finish line as quickly as you can.

- Four-direction movement with matching animations and a following camera
- Cars that spawn at random positions with random colours
- Title and result screens, with score carried between scenes
- Background music and positional car sound effects

**Controls:** `WASD` or arrow keys to move, `Space` or `Enter` to start

### 2. Platformer Shooter
[`Clear Code Tutorial/platformer-game`](Clear%20Code%20Tutorial/platformer-game)

A run-and-gun platformer with drone enemies.

- Mouse aiming, with the torso and legs animated separately
- Drones that chase the player and set off chain explosions
- TileMap level, dynamic lighting, tweens and a hit-flash shader
- Touch controls and Android export

**My own additions, beyond the tutorial**

- **Double jump**, reset on landing
- **Dash** inspired by Hollow Knight, with vertical movement frozen during the dash, a cooldown, a one-dash limit in mid-air and dashing in the last direction faced

**Controls:** `A`/`D` or arrow keys to move, `Space` to jump, `Q` to dash, left click to shoot

### 3. Mobile Platformer
[`Mobile Game Tutorial`](Mobile%20Game%20Tutorial)

A touch-friendly platformer with enemies, collectibles, spikes and moving platforms. I started from the tutorial's project and added:

- Start and Exit buttons on the main screen
- On-screen movement and jump buttons
- Android export setup

**Controls:** on-screen buttons, or `A`/`D` or arrow keys and `Space`

## What I learned

| Area | Topics |
|---|---|
| Fundamentals | Scenes, nodes, GDScript, signals, groups, autoloads |
| Movement and physics | `CharacterBody2D`, collision layers and masks, delta time |
| Visuals | Sprite animation, Y-sorting, TileMaps, lights, tweens, shaders |
| Interface and audio | Anchors, `CanvasLayer`, scene switching, music and sound effects |
| Mobile | Touch input and Android export |

The [commit history](https://github.com/1123adityapawar/Godot-Learning/commits) explains what I learned at each step, including the problems I ran into.

## Running the projects

| Project | Godot version |
|---|---|
| Frogger, Platformer Shooter, practice scenes | 4.7 |
| Mobile Platformer | 4.0 |

1. Clone the repository: `git clone https://github.com/1123adityapawar/Godot-Learning.git`
2. In Godot's Project Manager, choose **Import** and select the `project.godot` file of the project you want.
3. Press `F5` to run it.

Known platform problems are listed in [`known_android_issues.md`](known_android_issues.md).

## Credits

- Frogger and Platformer Shooter follow Clear Code's Godot tutorial. The Platformer's double jump and dash are my own additions.
- The Mobile Platformer is based on a separate mobile game tutorial.
- Frogger art is by [Kenney](https://kenney.nl/assets/roguelike-modern-city), and its music is [City on Speed by Section 31](https://opengameart.org/content/city-on-speed). Other asset sources are in [`asset sources.txt`](Clear%20Code%20Tutorial/frogger-game/asset%20sources.txt).

## Author

**Aditya Pawar**
