extends Node
#enemy count for each path3d
@export var enemy_count : int = randi_range(2,5)

@export var enemy_scene : PackedScene


func Spawn_enemies() -> void:
	if owner.can_have_enemies:
		var enemy_positions = get_enemy_spawnPoints()
		var enemy = null
	
	
		for enemy_pos in enemy_positions:
			enemy = enemy_scene.instantiate()
			add_child(enemy)
			enemy.global_position = enemy_pos + Vector3.UP
			
	
	
	
func get_enemy_spawnPoints() -> Array:
	var enemy_positions : Array = []
	var current_enemy_count : int 
	var enemy_path_follow : PathFollow3D
	var enemy_spawn_paths = owner.get_node("EnemySpawnPoint").get_children()
	
	
	for enemy_path in enemy_spawn_paths:
		current_enemy_count = 0
		enemy_path_follow = enemy_path.get_child(0)
		
		
		while current_enemy_count < enemy_count:
			enemy_path_follow.progress_ratio = randf()
			
			
			if not enemy_path_follow.global_position in enemy_positions:
				enemy_positions.append(enemy_path_follow.global_position)
				current_enemy_count += 1
		
	return enemy_positions
	
