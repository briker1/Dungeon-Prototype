extends CharacterBody3D

@onready var Detection_area : Area3D = $DetectionArea
@onready var state_machine : AIStateMachine = $StateMachine
@onready var Ray : RayCast3D = $RayCast3D
var Player : CharacterBody3D = null

func _ready() -> void:
	Detection_area.body_entered.connect(_player_found)
	Detection_area.body_exited.connect(_player_lost)
	
func _physics_process(delta: float) -> void:
	var body = Ray.get_collider()
	if Ray.enabled and Player != null:
		Ray.look_at(Vector3(Player.global_position.x,1,Player.global_position.z))
	if not body == null and body.is_in_group("player"):
		for child in state_machine.get_children():
				if child is AIstate:
					child.player = body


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
