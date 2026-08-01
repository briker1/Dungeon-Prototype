extends State




func enter() -> void:
	owner.get_node("AnimationPlayer").play("attack")
	state_machine.transation_to($"../IdleState")
