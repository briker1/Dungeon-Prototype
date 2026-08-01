extends AIstate

var is_attacking : bool = false
@export var attack_duration : float = 1.5
var cooldown_timer : float = 0.0

func enter() -> void:
	enemy = owner
	is_attacking = true
	cooldown_timer = attack_duration
	enemy.velocity = Vector3.ZERO
	
	if player:
		enemy.look_at(Vector3(player.global_position.x,player.global_position.y,player.global_position.z))
		
		enemy.get_node("AnimationPlayer").play("enemy/attack")
func physics_update(delta: float) -> void:
	if not is_attacking:
		cooldown_timer -= delta
		if cooldown_timer <= 0.0:
			check_transitions()
			
			
func check_transitions() -> void:
	enemy = owner
	if not player:
		state_machine.transation_to($"../IdleState")
		return
	
	var distance = enemy.global_position.distance_to(player.global_position)
	
	if distance > 2.0:
		state_machine.transation_to($"../ChasesState")
	else:
		enter()
		
func attack_finished() -> void:
	is_attacking = false
