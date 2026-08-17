class_name AIStateMachine
extends Node

@export var initial_state: AIstate
@export var animationPlayer : AnimationPlayer

var current_state: AIstate

func _ready() -> void:
	#give each child state a refrence back to the machine
	for child in get_children():
		if child is AIstate:
			child.state_machine = self
			child.nav_agent = $"../NavigationAgent3D"
			child.enemy = child.owner
	if initial_state:
		current_state = initial_state
		current_state.enter()

func _physics_process(delta: float) -> void:
	if current_state:
		current_state.physics_update(delta)
		

func transation_to(target_state: AIstate) -> void:
	if current_state == target_state:
		return
	animationPlayer.play("RESET") 
	animationPlayer.advance(0)
	current_state.exit()
	current_state = target_state
	current_state.enter()
