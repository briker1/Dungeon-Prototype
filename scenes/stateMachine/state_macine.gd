class_name StateMachine
extends Node

@export var initial_state: State
@export var state_owner : CharacterBody3D
@export var animationPlayer : AnimationPlayer

var current_state: State

func _ready() -> void:
	#give each child state a refrence back to the machine
	for child in get_children():
		if child is State:
			child.state_machine = self
	if initial_state:
		current_state = initial_state
		current_state.enter()
		
func _physics_process(delta: float) -> void:
	if current_state:
		current_state.physics_update(delta)
		
func _process(delta: float) -> void:
	if current_state:
		current_state.update(delta)
		
func transation_to(target_state: State) -> void:
	if current_state == target_state or not state_owner.is_input_allowed:
		return
		
	current_state.exit()
	current_state = target_state
	current_state.enter()
