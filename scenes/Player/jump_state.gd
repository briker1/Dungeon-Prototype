extends State

@export var jump_vertical_vector : float = 5.0


func enter() -> void:
	owner.get_node("AnimationPlayer").play("jump")
	print("Here JUMP ENTER")
	
func physics_update(delta: float) -> void:
	var player : CharacterBody3D = owner
	print("Here JUMP PHYSICS")
	
	if Input.is_action_just_pressed("jump") and player.is_on_floor():
		
		player.velocity.y += jump_vertical_vector * ProjectSettings.get_setting("physics/3d/default_gravity")
		player.move_and_slide()
		
	if not player.is_on_floor():
		state_machine.transation_to($"../IdleState")
	if Input.is_action_just_pressed("attack"):
		state_machine.transation_to($"../AttackState")
	
