extends Area3D

@onready var chest_top := $MeshInstance3D2
@export var assigned_item : PackedScene
@export var ItemGenerator : ItemRandomizer
var opened : bool = false


func _on_area_entered(area: Area3D) -> void:
	if area is PickUpComponent and not opened:
		opened = true
		var tween = get_tree().create_tween()
		tween.tween_property(chest_top,"rotation",deg_to_rad(-120.0),1.0)
		tween.parallel().tween_property(chest_top,"position",Vector3(0,0.8,0.8),1.0)
		if not assigned_item:
			assigned_item = ItemGenerator.create_item()
		var new_item = assigned_item.instantiate()
		add_child(new_item)
		new_item.position += Vector3(0,0,0)
		new_item.collision.disabled = true
		tween.tween_property(new_item,"position",Vector3(0,1,0),1.0)
		tween.tween_property(new_item.collision,"disabled",false,1.0)
