extends State
@export var speed : float = 7
func enter() -> void:
	if not owner.get_node("AnimationPlayer").is_playing():
		owner.get_node("AnimationPlayer").play("idle")

func physics_update(delta: float) -> void:
	var player : CharacterBody3D = owner

	var input := Input.get_vector("left","right","forward","backward")
	
	player.velocity.x = lerp(player.velocity.x,0.0,delta * speed)
	player.velocity.z = lerp(player.velocity.z,0.0,delta * speed)



	if input.length() > 0.1:
		state_machine.transation_to($"../RunState")
		return
	
	if Input.is_action_pressed("jump") and player.is_on_floor():
		state_machine.transation_to($"../JumpState")
		return
		
	if Input.is_action_just_pressed("attack") and owner.get_node("AnimationPlayer").current_animation != "attack":
		state_machine.transation_to($"../AttackState")
		return

	if player.gravity > 0.0:
		state_machine.transation_to($"../FallingState")
		return
