extends AIstate

var stagger_timer : float = 0.0

func enter() -> void:
	enemy = owner
	stagger_timer = 0.5
	enemy.velocity = Vector3.ZERO
	enemy.get_node("AnimationPlayer").play("enemy/stagger")
	
func physics_update(delta: float) -> void:
	stagger_timer -= delta
	if stagger_timer <= 0.0:
		check_transitions()
		
		
		

func check_transitions() -> void:
	if player:
		state_machine.transation_to($"../ChasesState")
	else:
		state_machine.transation_to($"../IdleState")
