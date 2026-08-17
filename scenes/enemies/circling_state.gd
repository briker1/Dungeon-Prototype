extends AIstate

@export var circle_speed := 2.5
@export var circle_radius := 10.0
@export var approach_strength := 1.5
@export var attack_range : float = 2.0
@export var circling_speed : float = 3.5
var surf_direction : float = [0.1,-0.1].pick_random()
var circling_pos : Vector3
@export var circling_duration : float = 1.5
var timer : float = 0.0

func enter() -> void:
	state_machine.animationPlayer.play("Running_Strafe_Right")
	timer = circling_duration
	circling_pos = player.global_position
	
func physics_update(delta: float) -> void:
	var to_player
	to_player = circling_pos - enemy.global_position
	to_player.y = 0.0

	var distance = to_player.length()

	if distance == 0:
		check_transitions()
		return

	var direction = to_player.normalized()

	# Perpendicular direction around player
	var tangent = Vector3(-direction.z, 0.0, direction.x)

	# Correct distance from player
	var radial = direction * (distance - circle_radius)

	var movement = tangent * circle_speed
	movement += radial * approach_strength
	
	nav_agent.target_position = enemy.global_position + movement + Vector3(0,-1,0)
	var next_pos = nav_agent.get_next_path_position()
	var dir = next_pos - enemy.global_position
	var ene_velo = dir * approach_strength
	enemy.velocity.x = ene_velo.x
	enemy.velocity.z = ene_velo.z
	
	_face_direction(
	circling_pos - enemy.global_position,
	delta
	)
	timer -= delta
	check_transitions()
	
	
	
func check_transitions() -> void:
	if not player:
		state_machine.transation_to($"../IdleState")
		return
	if enemy.global_position.distance_to(player.global_position) < 2.0:
		state_machine.transation_to($"../AttackState")
		return
	if timer <= 0.0:
		state_machine.transation_to($"../ChasesState")
		return
		
		
func _face_direction(dir,delta : float) -> void:
	dir.y = 0.0
	
	if dir.length() < 0.1:
		return
	
	var needed_angle = atan2(-dir.x,-dir.z)
	
	enemy.rotation.y = lerp_angle(enemy.rotation.y,needed_angle,delta * 10)
	
