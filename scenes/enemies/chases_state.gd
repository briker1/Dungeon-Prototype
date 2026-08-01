extends AIstate

@export var chase_speed : float = 4.5
@export var chase_max_distance : float = 15.0
@export var attack_range : float = 2.0


func enter() -> void:
	enemy.get_node("AnimationPlayer").play("enemy/run")
	
func physics_update(delta: float) -> void:
	if not player:
		check_transitions()
		return
		
	nav_agent.target_position = player.global_position
	var next_pos := nav_agent.get_next_path_position()
	var dir := (next_pos - enemy.global_position).normalized()
	dir.y = 0
	
	_face_direction(dir)
	enemy.velocity = dir * chase_speed 
	enemy.move_and_slide()
		
	check_transitions()



func check_transitions() -> void:
	enemy = owner
	if not player:
		state_machine.transation_to($"../IdleState")
		return
	if enemy.global_position.distance_to(player.global_position) >= chase_max_distance:
		state_machine.transation_to($"../PatrolState")
		return
	if enemy.global_position.distance_to(player.global_position) <= attack_range:
		state_machine.transation_to($"../AttackState")
		return

func _face_direction(dir : Vector3) -> void:
	if dir.length() > 0.1:
		enemy.look_at(enemy.global_position + dir)
