extends State

@export var model : Node3D
@export var hitbox : Area3D
@export var speed : float = 7
@export var turning_speed : float = 5.0
@onready var player : CharacterBody3D = owner
@onready var cam : Node3D = $"../../Camera/Camera y"


func enter() -> void:
	state_machine.animationPlayer.play("Running_B",0.1)

	
func physics_update(delta: float) -> void:
	var input : Vector2 = Input.get_vector("left","right","forward","backward")
	var direction : Vector3 = (cam.basis * Vector3(input.x * speed,0,input.y * speed))
	
	
	if direction.length() > 0.1:
		player.velocity.x = move_toward(player.velocity.x,direction.x,speed/2)
		player.velocity.z = move_toward(player.velocity.z,direction.z,speed/2)
		var dir_reverse = direction * -1
		_face_direction(dir_reverse,delta,model)
		_face_direction(-dir_reverse,delta,hitbox)
	
	if input.length() < 0.1:
		state_machine.transation_to($"../IdleState")
		return
	
	if Input.is_action_pressed("jump") and player.is_on_floor():
		state_machine.transation_to($"../JumpState")
		return
	
	if Input.is_action_just_pressed("attack"):
		state_machine.transation_to($"../AttackState")
		return
		
	if player.gravity > 0:
		state_machine.transation_to($"../FallingState")
		return



func _face_direction(dir,delta : float,target) -> void:
	dir.y = 0.0
	
	if dir.length() < 0.1:
		return
	
	var needed_angle = atan2(-dir.x,-dir.z)
	
	target.rotation.y = lerp_angle(target.rotation.y,needed_angle,delta * 10)
