extends Node
#chest count for each path3d
@export var max_chest_count : int = 1
@export var min_chest_count : int = 1
@export var item_scene : PackedScene
var chest_count 

@export var chest_scene : PackedScene


func Spawn_chests(assignedItem : item = null) -> void:
	chest_count = randi_range(min_chest_count,max_chest_count)
	if chest_count <= 0:
		chest_count = 1
	if owner.can_have_enemies:
		var chest_positions = get_chest_spawnPoints()
		var chest = null
		for chest_pos in chest_positions:
			chest = chest_scene.instantiate()
			if assignedItem :
				var worldItem = item_scene.instantiate()
				worldItem.resource_refrence = assignedItem 
				chest.assigned_item = worldItem
			chest.global_position = chest_pos + Vector3(0,0.5,0)
			var room_node = get_parent()
			
			add_child(chest)
			var direction = room_node.global_position - chest.global_position
			direction.y = 0

			var local_direction = room_node.global_basis.inverse() * direction

			if abs(local_direction.x) > abs(local_direction.z):
				local_direction.z = 0
			else:
				local_direction.x = 0

			var world_direction = room_node.global_basis * local_direction

			chest.look_at(chest.global_position + world_direction, Vector3.UP)
			print(room_node.global_position)
			print(direction)
	
	
func get_chest_spawnPoints() -> Array:
	var chest_positions : Array = []
	var current_chest_count : int 
	var chest_path_follow : PathFollow3D
	var chest_spawn_paths : Array = owner.get_node("ChestSpawnPoint").get_children()
	
	
	var chest_path = chest_spawn_paths.pick_random()
	current_chest_count = 0
	chest_path_follow = chest_path.get_child(0)
	
	
	while current_chest_count < chest_count and chest_path_follow:
		chest_path_follow.progress_ratio = randf()
		
		
		if not chest_path_follow.global_position in chest_positions:
			chest_positions.append(chest_path_follow.global_position)
			current_chest_count += 1
		
	return chest_positions
	
