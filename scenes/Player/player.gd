extends CharacterBody3D
#
#
#const SPEED = 10.0
#const JUMP_VELOCITY = 4.5

var pitch : float = 0
@export var mouse_sens : float = 0.002
@export var max_cam_angle : int = 75

@onready var camYaw = $"Camera y"
@onready var camPitch = $"Camera y/Camera x"

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		pitch = clamp(pitch - event.relative.y * mouse_sens,-deg_to_rad(max_cam_angle),deg_to_rad(max_cam_angle))
		camPitch.rotation.x = pitch
		camYaw.rotation.y += -(event.relative.x * mouse_sens)

#func _physics_process(delta: float) -> void:
	## Add the gravity.
	#if not is_on_floor():
		#velocity += get_gravity() * delta
#
	## Handle jump.
	#if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		#velocity.y = JUMP_VELOCITY
#
	## Get the input direction and handle the movement/deceleration.
	## As good practice, you should replace UI actions with custom gameplay actions.
	#var input_dir := Input.get_vector("left", "right", "forward", "backward")
	#var direction : Vector3 = (camYaw.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	#$Model.rotation.y = lerp_angle(rotation.y,camYaw.rotation.y,1)
	#if direction:
		#velocity.x = direction.x * SPEED
		#velocity.z = direction.z * SPEED
	#else:
		#velocity.x = move_toward(velocity.x, 0, SPEED)
		#velocity.z = move_toward(velocity.z, 0, SPEED)
#
	#move_and_slide()
