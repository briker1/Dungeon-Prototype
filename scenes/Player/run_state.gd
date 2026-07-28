extends State

@export var speed : float = 5.0


func enter() -> void:
	owner.get_node("AnimationPlayer").play("run")
	print("Here RUN ENTER")
	
func physics_update(delta: float) -> void:
	var player : CharacterBody3D = owner
	
	var input : Vector2 = Input.get_vector("left","right","forward","backward")
	
	var direction : Vector3 = (player.get_node("Camera y").basis * Vector3(input.x * speed,0,input.y * speed))
	
	player.velocity = direction
	
	player.move_and_slide()
	print("Here RUN PHYSICS")
	if input.length() < 0.1:
		state_machine.transation_to($"../IdleState")
	
	if Input.is_action_pressed("jump") and player.is_on_floor():
		state_machine.transation_to($"../JumpState")
	
	if Input.is_action_just_pressed("attack"):
		state_machine.transation_to($"../AttackState")
