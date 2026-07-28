extends State

func enter() -> void:
	owner.get_node("AnimationPlayer").play("idle")
	print("Here IDLE ENTER")

func physics_update(delta: float) -> void:
	var player : CharacterBody3D = owner
	print("Here IDLE PHYSICS")
	var input := Input.get_vector("left","right","forward","backward")
	
	if input.length() > 0.1:
		state_machine.transation_to($"../RunState")
		return
	
	if Input.is_action_pressed("jump") and player.is_on_floor():
		state_machine.transation_to($"../JumpState")
		
	if Input.is_action_just_pressed("attack"):
		state_machine.transation_to($"../AttackState")
