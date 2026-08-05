extends State

@export var speed : float = 7
@export var turning_speed : float = 5.0

func enter() -> void:
	owner.get_node("AnimationPlayer").play("run")
	
func physics_update(delta: float) -> void:
	var player : CharacterBody3D = owner
	var cam : Node3D = player.get_node("Camera")
	var input : Vector2 = Input.get_vector("left","right","forward","backward")
	
	var direction : Vector3 = (cam.get_node("Camera y").basis * Vector3(input.x * speed,0,input.y * speed))
	
	if direction.length() > 0.1:
		player.velocity.x = move_toward(player.velocity.x,direction.x,speed * delta)
		player.velocity.z = move_toward(player.velocity.z,direction.z,speed * delta)
		var Needed_rot = atan2(-direction.x,-direction.z)
		var Model = player.get_node("Model")
		Model.rotation.y = lerp_angle(Model.rotation.y,Needed_rot,delta * turning_speed)
		player.get_node("HitBoxcomponent").rotation.y = Model.rotation.y
	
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
