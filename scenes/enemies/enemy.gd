extends CharacterBody3D

@onready var Detection_area : Area3D = $DetectionArea
@onready var state_machine : AIStateMachine = $StateMachine


func _ready() -> void:
	Detection_area.body_entered.connect(_player_found)
	Detection_area.body_exited.connect(_player_lost)
	
func _player_found(body: Node3D) -> void:
	if body.is_in_group("player"):
		for child in state_machine.get_children():
			if child is AIstate:
				print(body)
				child.player = body
				
func _player_lost(body : Node3D) -> void:
	if body.is_in_group("player"):
		for child in state_machine.get_children():
			if child is AIstate:
				child.player = null
