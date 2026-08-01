extends AIstate

@export var patrol_speed : float = 2.0

var waypoints : Array[Marker3D] = []
var waypoints_current_index : int = 0

func enter() -> void:
	enemy.get_node("AnimationPlayer").play("enemy/walk")
	waypoints = _get_waypoints()
	if waypoints.size() > 0:
		var target : Vector3= waypoints.pick_random().global_position
		_set_target(target)
	
	
func physics_update(delta: float) -> void:
	if nav_agent.is_navigation_finished():
		waypoints_current_index = (waypoints_current_index + 1) % waypoints.size()
		_set_target(waypoints.pick_random().global_position)
	
	var next_pos := nav_agent.get_next_path_position()
	var direction := (next_pos - enemy.global_position).normalized()
	direction.y = 0
	enemy.velocity = direction * patrol_speed
	_face_direction(direction)
	enemy.move_and_slide()
	
	
	check_transitions()
	
	
func check_transitions() -> void:
	if player:
		state_machine.transation_to($"../ChasesState")
	
func _set_target(pos : Vector3) -> void:
	nav_agent.target_position = Vector3(pos.x,1,pos.z)

func _face_direction(dir : Vector3) -> void:
	if dir.length() > 0.1:
		enemy.look_at(enemy.global_position + dir)

func _get_waypoints() -> Array[Marker3D]:
	
	var points :Array[Marker3D] = []
	var main := enemy.get_parent()
	var group := main.get_node_or_null("Waypoints")
	if group:
		for child in group.get_children():
			if child is Marker3D:
				points.append(child)
	
	return points
