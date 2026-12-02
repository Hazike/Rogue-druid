# Rogue Druid

A tower defense prototype made in **Godot 4.7** with **GDScript**. Enemies walk a fixed path in waves; between waves you spend money on towers and place them on the map.

> **Status:** prototype. The core loop works (buy, place, defend, earn), but there is no win or lose condition yet. See [Known issues](#known-issues).

## How to play

1. In the buying phase, pick a tower and click a free tile to place it. Red tiles can't be built on.
2. Press **Start** to send the next wave.
3. Each enemy you kill gives money. Each enemy that reaches the end of the path takes money away.
4. When the wave is over, you are back in the buying phase.

After the three designed waves, the game keeps generating new ones, each with 10% more enemies plus one.

### Controls

| Input | Action |
| --- | --- |
| Left click | Place the selected tower |
| Mouse wheel | Zoom in / out |
| Esc | Pause / resume |
| 0.5x / 2x buttons | Slow down / speed up the game |

## Towers

| Tower | Attack | Damage | Shots per second | Range | Price |
| --- | --- | --- | --- | --- | --- |
| Tree | Physical | 3 | 1 | 160 | 25 |
| Ball | Magic | 8 | 0.5 | 200 | 35 |
| Tower 3 | Physical, area | 10 | 0.2 | 120 | 50 |

## Damage types

Every enemy has a defense type, and the damage it takes depends on the attack type (`types.gd`):

| Defense | Physical | Magic |
| --- | --- | --- |
| Light | 1.2x | 0.6x |
| Medium | 1.0x | 1.0x |
| High | 0.6x | 1.2x |

So mixing physical and magic towers matters: armored enemies shrug off physical attacks.

## Running the project

1. Install [Godot 4.7](https://godotengine.org/download).
2. Clone the repository: `git clone https://github.com/Hazike/Rogue-druid.git`
3. In the Godot Project Manager, click **Import** and select `project.godot`.
4. Press **F5** to run.

## Architecture

The systems talk through **signals**, so they don't hold references to each other. Waves are **Resources**, so new waves are made in the editor without touching code.

| Script | Responsibility |
| --- | --- |
| `world.gd` | Game phases (buying / wave), tile selection and tower placement on the `TileMapLayer` |
| `spawner.gd` | Runs the waves along a `Path2D` and generates new ones after the last designed wave |
| `wave.gd` | `Resource` with the enemy count and a weighted pool of enemy scenes |
| `enemy.gd` / `enemy_big.gd` | Enemies as `PathFollow2D`: movement, health bar, damage and death |
| `tower.gd` / `aoe_tower.gd` | Detect enemies in range with an `Area2D` and fire projectiles on a timer |
| `projectile.gd` / `aoe_projectile.gd` | Single-target projectile, and an area projectile that hits everything in a `ShapeCast2D` |
| `player.gd` | Player money; emits `money_changed` |
| `hud.gd`, `tower_button.gd`, `money_label.gd` | Pause menu, tower buttons (disabled when you can't afford them) and money display |
| `types.gd` | Autoload with the attack/defense types and the damage table |

Main signal flow:

- `EnemiesSpawner.spawned_enemy` → `Player` connects to the enemy's `died` signal to add or remove money.
- `Enemy.died` → `EnemiesSpawner` counts the enemies left and emits `ended_wave`.
- `EnemiesSpawner.ended_wave` → `World` goes back to the buying phase.
- `Player.money_changed` → money label and tower buttons update.

Diagrams are in [`diagrams/`](diagrams) (open them in [diagrams.net](https://app.diagrams.net)):

- `Architecture.drawio`: how the nodes and scripts connect.
- `BuyingTowerFlowchart.drawio`: the tower buying and placing flow.

## Known issues

- **No win or lose condition.** `player.gd` has a `health` variable that isn't used yet; enemies that get through only cost money.
- **No way to cancel a placement.** Once a tower is selected, you have to place it or pick another one.
- **The camera only zooms.** It can't be moved around the map.
- **The speed buttons stack.** Pressing 2x twice makes the game 4x faster, and the current speed isn't shown on screen.
