extends State


@export var jump_velocity : float = 8.0

func enter() -> void:
	var player : CharacterBody3D = owner
	state_machine.animationPlayer.play("Jump_Start",0.1)
	player.gravity = -jump_velocity
	player.velocity.y = player.gravity
	state_machine.transation_to($"../FallingState")
