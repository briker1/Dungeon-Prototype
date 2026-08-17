extends State

@export var hurtbox : HurtBoxComponent
@export var player : CharacterBody3D
@export var model : Node3D
@export var stun_duration : float = 0.5
var stun_timer : float

func enter() -> void:
	stun_timer = stun_duration
	player.velocity = Vector3(0,0,-1) * model.basis
	model.scale = Vector3(0.5,1.5,0.5)
	
	
	
func physics_update(delta: float) -> void:
	model.scale = lerp(model.scale,Vector3(1,1,1),delta * 10)
	stun_timer -= delta
	if stun_timer <= 0:
		state_machine.transation_to($"../IdleState")
