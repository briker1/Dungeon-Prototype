extends State


func enter() -> void:
	owner.get_node("AnimationPlayer").play("falling")

	
func physics_update(delta: float) -> void:
	var player : CharacterBody3D = owner
	player.velocity.y = - player.gravity

	if player.is_on_floor():
		state_machine.transation_to($"../IdleState")
