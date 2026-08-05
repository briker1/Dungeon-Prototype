extends Node3D
class_name HealthComponent

@export var health : int
@export var max_health : int

signal died
signal hurt

func _ready() -> void:
	health = max_health

func _damage(total : int) -> void:
	if health < 0:
		return
	if health > 0:
		health = clampi(health - (total - %StatsComponent.total_defense),0,max_health)
		hurt.emit()
	if health == 0:
		died.emit()
	print(health)

func _heal(total : int) -> void:
	if health > 0:
		health = clamp(health + total,0,max_health)


func _on_stats_component_stats_update() -> void:
	max_health = %StatsComponent.total_health
