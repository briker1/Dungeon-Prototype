extends Area3D
class_name PickUpComponent

@export var inventory : InventoryComponent

func _on_area_entered(area: Area3D) -> void:
	print(area)
	if area is WorldItem:
		if area.resource_refrence != null:
			if inventory.add(area.resource_refrence):
				area.free()
