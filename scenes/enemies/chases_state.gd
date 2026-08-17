extends AIstate

@export var chase_speed : float = 4.5
@export var chase_max_distance : float = 15.0
@export var attack_range : float = 2.0
@export var circling_distance : float = 10


func enter() -> void:
	state_machine.animationPlayer.play("Running_A",0.1)

func physics_update(delta: float) -> void:
	if not player:
		check_transitions()
		return
		
	nav_agent.target_position = player.global_position
	var next_pos := nav_agent.get_next_path_position()
	var dir := (next_pos - enemy.global_position).normalized()
	dir.y = 0.0
	
	_face_direction(dir ,delta)
	enemy.velocity = dir * chase_speed 
		
	check_transitions()



func check_transitions() -> void:
	enemy = owner
	if not player:
		state_machine.transation_to($"../IdleState")
		return
	if randf() < 0.02:
		if enemy.global_position.distance_to(player.global_position) >= (circling_distance - 0.5) and enemy.global_position.distance_to(player.global_position) <= (circling_distance + 0.5) :
			state_machine.transation_to($"../CirclingState")
			return
		
	if enemy.global_position.distance_to(player.global_position) >= chase_max_distance :
		state_machine.transation_to($"../PatrolState")
		return
	if enemy.global_position.distance_to(player.global_position) <= attack_range:
		state_machine.transation_to($"../AttackState")
		return

func _face_direction(dir,delta : float) -> void:
	dir.y = 0.0
	
	if dir.length() < 0.1:
		return
	
	var needed_angle = atan2(-dir.x,-dir.z)
	
	enemy.rotation.y = lerp_angle(enemy.rotation.y,needed_angle,delta * 10)
