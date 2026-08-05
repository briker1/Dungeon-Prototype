extends CharacterBody3D
#
#
#const SPEED = 10.0
#const JUMP_VELOCITY = 4.5


var pitch : float = 0
@export var mouse_sens : float = 0.002
@export var max_cam_angle : int = 75
@export var gravity : float = 0.0
@export var height : float = 2.0 
@export var distance : float = 5.0
@export var follow_speed : float = 5.0

@onready var Ui_manager := $"Ui manager"
@onready var camYaw : Node3D = $"Camera/Camera y"
@onready var camPitch : Node3D = $"Camera/Camera y/Camera x"

	
func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		pitch = clamp(pitch - event.relative.y * mouse_sens,-deg_to_rad(max_cam_angle),deg_to_rad(max_cam_angle))
		camPitch.rotation.x = pitch
		camYaw.rotation.y += -(event.relative.x * mouse_sens)

#func _process(delta: float) -> void:
	#var target_position = global_transform.origin - global_transform.basis.z * distance + Vector3.UP * height
	#$Camera.global_transform.origin = $Camera.global_transform.origin.lerp(target_position,follow_speed * delta) 
	#$Camera.look_at(global_transform.origin,Vector3.UP)

func _physics_process(delta: float) -> void:
	#gravity never stops in all states so its calculated inside the player node
	_handle_gravity(delta)
	move_and_slide()
	
	#mouse mode controlled by the ui manager
	if Ui_manager.is_ui_active():
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	else:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		
	#inventory controlls 
	if Input.is_action_just_pressed("inventory"):
		Ui_manager.toggle_ui("Inventory")
		print('+++++++++++++++++++++++++++++++++++++')
		print(%StatsComponent.total_attack)
		print(%StatsComponent.total_defense)
		print(%StatsComponent.total_health)
		print(%StatsComponent.total_mana)
		print(%StatsComponent.total_speed)
		print(%StatsComponent.total_stamina)
		
		print('+++++++++++++++++++++++++++++++++++++')
		print("inventory")
		for x in $InventoryComponent.inventory:
			print(x.slot," ",x.quantity)
			
		print('+++++++++++++++++++++++++++++++++++++')
	

func _handle_gravity(delta : float) -> void:
	gravity += 25 * delta
	
	if gravity > 0 and is_on_floor():
		gravity = 0
		
		
	if Input.is_action_just_pressed("ui_up"):
		position.y = 50
