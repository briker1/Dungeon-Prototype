# Dungeon Prototype

A third-person dungeon action prototype built with **Godot 4.8**. It combines procedural dungeon generation, melee combat, enemy AI, loot, equipment, an inventory, health and stats, and a key-and-exit objective.

demo Video : https://youtu.be/NchlOTk4yWk

## Features

- Procedurally generated dungeon layouts with a start room and exit
- Navigation validation that regenerates the map until every room is reachable
- Third-person movement, jumping, camera controls, and melee attacks
- Enemy patrol, chase, attack, stagger, and death states
- Random enemy and chest placement
- Chest loot with weapons and armor of different rarities
- Inventory and equipment management
- Health, defense, attack, mana, speed, and stamina stats
- Key quest: find the key, open the exit, and win
- Main menu, loading screen, objective HUD, win/loss screen, and sound effects

## Controls

| Action | Input |
| --- | --- |
| Move | `W`, `A`, `S`, `D` |
| Jump | `Space` |
| Attack | Left mouse button |
| Open inventory | `E` |
| Rotate camera | Mouse |

Inventory items can be used or removed directly from the inventory UI. Weapons and armor are equipped when used.

## Running the Project

1. Install **Godot 4.8** or a compatible Godot 4 version.
2. Open Godot and select **Import**.
3. Choose `project.godot` in this repository.
4. Open and run the project from the editor.

The main scene is `main_menu.tscn`.

## Project Structure

- `scenes/main.tscn` / `scenes/main.gd`: dungeon session, generation validation, spawning, HUD, win/loss flow
- `scenes/room_manager.gd`: procedural room layout and room placement
- `scenes/Player/`: third-person player, camera, player state machine, and attack states
- `scenes/enemies/`: enemy scene, enemy states, and combat behavior
- `scenes/Components/`: health, inventory, equipment, combat, stats, and world-item components
- `scenes/Ui/`: inventory UI and UI state management
- `scenes/items/`: weapons and armor resources
- `scenes/rooms/`: reusable dungeon room scenes and spawn logic
- `assets/`: models, textures, animations, and reusable scene assets
- `test/`: imported character and animation assets used for testing
- `project.godot`: engine configuration, input mappings, physics layers, and rendering settings
- `export_presets.cfg`: Windows desktop export configuration

## Gameplay Loop

1. Start a new game from the main menu.
2. The dungeon generator creates a room network and validates that all rooms are reachable.
3. Enemies and chests are placed according to the dungeon configuration.
4. Explore the dungeon, defeat enemies, open chests, and collect loot.
5. Use the collected key to open the exit door.
6. Reach the open exit to win, or lose all health and return to the death screen.
