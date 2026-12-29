extends State


@onready var player : CharacterBody3D = owner
@onready var cam : Node = $"../../Camera"
@export var model : Node3D
@export var hitbox  : Area3D
var attack_finished : bool= false

func enter() -> void:
	%AttackSound.play()
	attack_finished = false
	state_machine.animationPlayer.play("Melee_1H_Attack_Slice_Horizontal")

func physics_update(delta: float) -> void:
	owner.velocity.x = lerpf(owner.velocity.x,0.0,exp(delta * 5))
	owner.velocity.z = lerpf(owner.velocity.z,0.0,exp(delta * 5))
	var dir : Vector3 = (cam.get_node("Camera y").basis * Vector3(0,0, -1))
	_face_direction(-dir,delta,model)
	#the hitbox should snap immidealty so we set delta to 1.0 instead
	_face_direction(dir,delta,hitbox)
	

func update(_delta: float) -> void:
	if attack_finished:
		state_machine.transation_to($"../IdleState")
		
	
func _face_direction(dir,delta : float,target) -> void:
	dir.y = 0.0
	
	if dir.length() < 0.1:
		return
	
	var needed_angle = atan2(-dir.x,-dir.z)
	
	target.rotation.y = lerp_angle(target.rotation.y,needed_angle,delta * 10)
	
	
func attack_finshed():
	attack_finished = true
