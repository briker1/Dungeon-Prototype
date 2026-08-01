class_name AIstate
extends Node

var state_machine : AIStateMachine
var enemy : CharacterBody3D 
var nav_agent : NavigationAgent3D
var player : CharacterBody3D

func enter() -> void:
	pass

func exit() -> void:
	pass
	
func physics_update(delta: float) -> void:
	pass

func check_transitions() -> void:
	pass
