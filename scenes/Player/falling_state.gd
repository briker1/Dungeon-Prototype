extends State


func enter() -> void:
	state_machine.animationPlayer.play("Jump_Idle",0.1)
	

	
func physics_update(delta: float) -> void:
	var player : CharacterBody3D = owner
	
	
	if Input.is_action_just_pressed("attack"):
		state_machine.transation_to($"../AttackState")

	if player.is_on_floor():
		state_machine.animationPlayer.play("Jump_Land",0.1)
		state_machine.transation_to($"../IdleState")
