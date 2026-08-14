extends State




func enter() -> void:
	owner.get_node("AnimationPlayer").play("attack")

func physics_update(delta: float) -> void:
	owner.velocity.x = lerpf(owner.velocity.x,0.0,delta * 5)
	owner.velocity.z = lerpf(owner.velocity.z,0.0,delta * 5)

func update(_delta: float) -> void:
	if not owner.get_node("AnimationPlayer").is_playing():
		state_machine.transation_to($"../IdleState")
