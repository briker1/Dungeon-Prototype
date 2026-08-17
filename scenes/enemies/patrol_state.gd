extends AIstate

@export var patrol_speed : float = 2.0

var waypoints : Array = []
var waypoints_current_index : int = 0

func enter() -> void:
	state_machine.animationPlayer.play("Walking_A")
	waypoints = _get_waypoints_b()
	if waypoints.size() > 0:
		var path : PathFollow3D = waypoints.pick_random()
		path.progress_ratio = randf()
		var target = Vector3(path.global_position.x,path.global_position.y + 0.1,path.global_position.z)
		_set_target(target)
	
	
func physics_update(delta: float) -> void:
	if waypoints:
		if nav_agent.is_navigation_finished():
			var path : PathFollow3D = waypoints.pick_random()
			path.progress_ratio = randf()
			var target = Vector3(path.global_position.x,path.global_position.y + 0.1,path.global_position.z)
			_set_target(target)
		var next_pos := nav_agent.get_next_path_position()
		var direction := (next_pos - enemy.global_position).normalized()
		direction.y = 0
		enemy.velocity = direction * patrol_speed
		_face_direction(direction ,delta)
		
		
	check_transitions()
	
	
func check_transitions() -> void:
	if player:
		state_machine.transation_to($"../ChasesState")
		return
	if enemy.position.distance_to(nav_agent.target_position) < 3:
		state_machine.transation_to($"../IdleState")
		return
	
func _set_target(pos : Vector3) -> void:
	nav_agent.target_position = Vector3(pos.x,pos.y,pos.z)

func _face_direction(dir,delta : float) -> void:
	dir.y = 0.0
	
	if dir.length() < 0.1:
		return
	
	var needed_angle = atan2(-dir.x,-dir.z)
	
	enemy.rotation.y = lerp_angle(enemy.rotation.y,needed_angle,delta * 10)

func _get_waypoints() -> Array[Marker3D]:
	
	var points :Array[Marker3D] = []
	var main := enemy.get_parent()
	var group := main.get_node_or_null("Waypoints")
	if group:
		for child in group.get_children():
			if child is Marker3D:
				points.append(child)
	
	return points


func _get_waypoints_b() -> Array:
	var paths : Array = get_tree().get_nodes_in_group("Waypoints")
	return paths
