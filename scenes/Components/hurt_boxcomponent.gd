extends Area3D
class_name HurtBoxComponent

@export var Health : HealthComponent

func _on_area_entered(area: Area3D) -> void:
	if area is HitBoxcomponent:
		Health._damage(area.damage)
