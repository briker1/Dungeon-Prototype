extends Area3D
class_name HitBoxcomponent

@export var stats : StatsComponent

var damage : int





func _on_stats_component_stats_update() -> void:
	damage = stats.total_attack
