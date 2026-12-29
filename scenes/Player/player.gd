extends CharacterBody3D


var pitch : float = 0
@export var mouse_sens : float = 0.002
@export var max_cam_angle : int = 75
@export var gravity : float = 0.0
@export var height : float = 2.0 
@export var distance : float = 5.0
@export var follow_speed : float = 5.0
var is_input_allowed : bool
@export var cam_yaw_offset : float = 1.0
@export var model : Node3D
@onready var state_machine : = $StateMacine
@onready var Ui_manager := $"Ui manager"
@onready var camYaw : Node3D = $"Camera/Camera y"
@onready var camPitch : Node3D = $"Camera/Camera y/Camera x"
@onready var InventoryCom : InventoryComponent = $InventoryComponent
@onready var HealthCom : HealthComponent = $HealthComponent

func _ready() -> void:
	var main = get_parent()
	HealthCom.died.connect(main._lost)
func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		pitch = clamp(pitch - event.relative.y * mouse_sens,-deg_to_rad(max_cam_angle),deg_to_rad(max_cam_angle))
		camPitch.rotation.x = pitch
		camYaw.rotation.y += -(event.relative.x * mouse_sens)

func _physics_process(delta: float) -> void:
	#gravity never stops in all states so its calculated inside the player node
	
	_handle_gravity(delta)
	velocity.y = -gravity
	move_and_slide()
	
	#camera follow 
	camYaw.global_position.x = lerp(camYaw.global_position.x ,global_position.x,delta * 4)
	camYaw.global_position.y = lerp(camYaw.global_position.y, global_position.y + cam_yaw_offset ,delta * 4)
	camYaw.global_position.z = lerp(camYaw.global_position.z, global_position.z,delta * 4)
	
	#reversing on hit effect
	model.scale = lerp(model.scale,Vector3(1,1,1),delta * 10)
	
	#mouse mode controlled by the ui manager
	if Ui_manager.is_ui_active():
		state_machine.transation_to($StateMacine/IdleState)
		is_input_allowed = false
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	else:
		is_input_allowed = true
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		
	#inventory controlls 
	if Input.is_action_just_pressed("inventory"):
		Ui_manager.toggle_ui("Inventory")

func _handle_gravity(delta : float) -> void:
	gravity += 25 * delta
	
	if gravity > 0 and is_on_floor():
		gravity = 0
		
		


func _on_health_component_hurt() -> void:
	model.scale = Vector3(0.5,1.5,0.5)
	%hitSound.play()
