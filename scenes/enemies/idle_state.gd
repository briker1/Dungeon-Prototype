extends AIstate

@export var min_idle_time : float = 2.0
@export var max_idle_time : float = 5.0

var idle_timer : float = 0.0


func enter() -> void:
	enemy = owner
	idle_timer = randf_range(min_idle_time,max_idle_time)
	enemy.get_node("AnimationPlayer").play("enemy/idle")
	enemy.velocity = Vector3.ZERO
	
func physics_update(delta: float) -> void:
	idle_timer -= delta
	check_transitions()
	
func check_transitions() -> void:
	if player:
		state_machine.transation_to($"../ChasesState")
		return
	if idle_timer <= 0.0:
		state_machine.transation_to($"../PatrolState")
