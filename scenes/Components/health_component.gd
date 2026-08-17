extends Node3D
class_name HealthComponent

@export var health : int
@export var max_health : int
var initialized : bool = false

signal died
signal hurt
signal initial



func _damage(total : int) -> void:
	if health >= 0:
		health = clampi(health - (total - %StatsComponent.total_defense),0,max_health)
		if health == 0:
			died.emit()
			return
		else :
			hurt.emit()
	
	print(owner.name,":",health)

func _heal(total : int) -> void:
	if health > 0:
		health = clamp(health + total,0,max_health)


func _on_stats_component_stats_update() -> void:
	max_health = %StatsComponent.total_health
	initial.emit()


func _on_initial() -> void:
	if not initialized:
		health = max_health
		initialized = true
	
