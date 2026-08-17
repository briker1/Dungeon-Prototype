extends CharacterBody3D

@onready var Detection_area : Area3D = $DetectionArea
@onready var state_machine : AIStateMachine = $StateMachine
@onready var Ray : RayCast3D = $RayCast3D
@export var model :Node3D


var gravity : float
var Player : CharacterBody3D = null

func _ready() -> void:
	Detection_area.body_entered.connect(_player_found)
	Detection_area.body_exited.connect(_player_lost)
	
func _physics_process(delta: float) -> void:
	var body = Ray.get_collider()
	if Ray.enabled and Player != null:
		Ray.look_at(Vector3(Player.global_position.x,Player.global_position.y ,Player.global_position.z))
	if not body == null and body.is_in_group("player"):
		for child in state_machine.get_children():
				if child is AIstate:
					child.player = body
	move_and_slide()


func _player_found(body: Node3D) -> void:
	if body.is_in_group("player"):
		Ray.enabled = true
		Player = body
		
func _player_lost(body : Node3D) -> void:
	if body.is_in_group("player"):
		Ray.enabled = false
		for child in state_machine.get_children():
			if child is AIstate:
				child.player = null
				

func _handle_gravity(delta : float) -> void:
	gravity += 25 * delta
	
	if gravity > 0 and is_on_floor():
		gravity = 0


func _on_health_component_died() -> void:
	state_machine.transation_to($StateMachine/DeadState)
	state_machine.animationPlayer.play("Death_B")
	$HurtBoxcomponent/CollisionShape3D.disabled = true
	await state_machine.animationPlayer.animation_finished
	queue_free()


func _on_health_component_hurt() -> void:
	state_machine.transation_to($StateMachine/StaggerState)
