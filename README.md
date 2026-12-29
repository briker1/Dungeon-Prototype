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

## Technical Implementation

- **Procedural dungeon generation:** `RoomManager` starts with a random cell in a 15 x 15 grid and recursively creates the main path. The dungeon array uses `S` for the start, `E` for the exit, `C` for the main path, numbered markers for branches, and zero for empty cells. Recursion backtracks when movement is blocked, so the main path can find an unoccupied route, and additional branches are generated from randomly selected path cells.
- **2D-to-3D room translation:** After generation, `RoomManager` scans each occupied grid cell and detects its neighboring rooms as a `Vector4i` in the order `(up, right, down, left)`. It loads reusable room scenes and matches the neighbor mask to each room's `current_direction`, rotating the room scene as needed. The rooms are placed on a fixed 20-unit grid to form the navigable 3D dungeon.
- **Generation and navigation validation:** `Main` waits for the navigation region to bake, then checks the generated dungeon with a `NavigationAgent3D` from the spawn point. If any room is unreachable, the existing rooms are removed and generation is retried. This keeps the start room, generated rooms, and exit connected before the player is spawned.
- **Room population:** The validated dungeon contains start, enemy, chest, waypoint, and exit locations. `Main` selects a percentage of enemy-capable rooms for enemy spawners and guarantees a key chest before placing additional chests. Chests use random item generation to provide weapons or armor with variable rarity and stats.
- **Player state machine:** The player uses `StateMachine` to separate idle, run, jump, falling, and attack behavior. The state machine forwards physics and update processing to the active state and handles transitions while UI input is inactive. Player physics, camera follow, gravity, mouse-look, and inventory toggling are handled in `player.gd`.
- **Enemy AI state machine:** Enemies use `AIStateMachine` with idle, patrol, chase, circling, attack, stagger, and dead states. The patrol state follows waypoint paths, the chase state uses `NavigationAgent3D` to pursue the player, and transitions are based on player detection and distance. The enemy detection area and ray cast update the active state with the current player target.
- **Combat and components:** Health, hurt/hit areas, stats, equipment, inventory, and world items are separated into reusable components. Damage applies the current defense value, defeated entities emit death state changes, equipment contributes attack or defense bonuses, and stats combine equipment bonuses with base values.
- **Inventory and loot:** The inventory stores stackable and non-stackable items in fixed slots. Items can be used or removed through the UI; weapons and armor are routed to equipment slots. `WorldItem` and chest components connect generated loot to the player's pickup area.
- **Key and exit objective:** The exit checks the player's inventory for an item named `Key`. Without the key, it displays a reminder; with the key, it opens its animation and enables the win trigger. Entering the open exit calls the win flow, while a health component death event calls the loss flow.
- **Map check and regeneration loop:** `_on_room_manager_map_generated()` starts after `RoomManager` has instanced every dungeon room and special location. `Main` first calls `bake_navigation_mesh()` on the `rooms` node, awaits `bake_finished`, and allows several physics frames for the navigation server to publish the baked data.
  - It locates the `SpawnPoint` instance and creates a temporary `Node3D` plus `NavigationAgent3D` at that position. The temporary agent is not a player; it is used only to test navigation routes between the generated start point and the rest of the dungeon.
  - `validate_dungeon()` iterates through every room stored below `roomManager/rooms` and assigns each room position to `NavigationAgent3D.target_position`. If `is_target_reachable()` returns `false`, validation fails and the agent is cleaned up immediately.
  - For a failed map, `_on_room_manager_map_generated()` increments `attempts`, frees all generated children under the navigation/room container, and calls `roomManager._ready()` again. `_ready()` clears the dungeon and candidate arrays, creates a new layout, translates it into 3D rooms, and emits `Map_generated` for another validation pass.
  - Once every room is reachable, `finished` is set and `map_is_valid` is emitted. `_on_map_is_valid()` guarantees that the player spawns at `SpawnPoint`, enemy and chest populations are added, and the loading screen is removed only after validation succeeds.

## Design Decisions

  - **Using Godot:**: I chose Godot because it is lightweight, accessible, and provides the tools I needed for a 3D project. Its node-based architecture and GDScript also made it easier to experiment with different gameplay systems and organize them into reusable components.
  - **Making a Game:**: I have experimented with different fields, including machine learning and web development, but game development is the one that interests me most. I enjoy examining how mechanics in other games work and figuring out how to implement similar systems myself, especially when it involves finding efficient algorithms and designing interconnected gameplay mechanics.(don't look at my procedural generation algorithm :])

## Challenges

  - **Procedural Dungeon Generation:** One of the main challenges was generating dungeon layouts that were not only randomized but also playable. A generated layout could contain rooms that were visually placed but not properly connected. I addressed this by implementing a navigation validation process that checks room accessibility and regenerates the dungeon when validation fails.
  - **Navigation Mesh Generation:** Generating navigation meshes for a dungeon assembled at runtime was challenging because navigation data needed to be baked after the rooms were instantiated. I had to coordinate the baking process with dungeon generation and wait for the navigation server to finish updating before validating the map.
  - **Enemy AI and State Management:** Implementing enemy behaviour required managing several states, including patrolling, chasing, circling, attacking, staggering, and dying. Separating these behaviours into individual states made the AI easier to manage and allowed transitions to be handled independently.
  - **Connecting Gameplay Systems:** Another challenge was making different systems work together. For example, equipment needed to affect player stats, inventory items needed to interact with chests and world pickups, and combat needed to communicate with health and death systems. I organized these responsibilities into reusable components to make their interactions easier to manage.

