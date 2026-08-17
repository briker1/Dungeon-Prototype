extends State
@export var speed : float = 7

@onready var player : CharacterBody3D = owner
var input 

func enter() -> void:
	var idle = ["Idle_A","Idle_B"].pick_random()
	state_machine.animationPlayer.play(idle,0.1)

func physics_update(delta: float) -> void:

	input = Input.get_vector("left","right","forward","backward")
	check_transitions()
	player.velocity.x = lerp(player.velocity.x,0.0,exp(delta * speed))
	player.velocity.z = lerp(player.velocity.z,0.0,exp(delta * speed))





func check_transitions() -> void:
	if input.length() > 0.1:
		state_machine.transation_to($"../RunState")
		return
	
	if Input.is_action_pressed("jump") and player.is_on_floor():
		state_machine.transation_to($"../JumpState")
		return
		
	if Input.is_action_just_pressed("attack") and state_machine.animationPlayer.current_animation != "Melee_1H_Attack_Slice_Horizontal":
		state_machine.transation_to($"../AttackState")
		return

	if player.gravity > 0.0:
		state_machine.transation_to($"../FallingState")
		return
