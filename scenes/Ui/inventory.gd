extends Control

@export var inventory_component : InventoryComponent

@onready var item_list = $ItemList

enum inventory_actions {
	USE, 
	NOTHING, 
	REMOVE
}


func _ready() -> void:
	visible = false

func _on_item_list_item_clicked(index: int, at_position: Vector2, mouse_button_index: int) -> void:
	if mouse_button_index == 1 and inventory_component:
		print("index:", index)
		var action = index % 3
		if action == inventory_actions.REMOVE:
			var target = index / 3
			var needed = get_real_col(target)
			if needed != -1:
				inventory_component.remove(needed)
			return
		if action == inventory_actions.NOTHING:
			return
		#last case is use
		if action == inventory_actions.USE:
			var target = index / 3
			var needed = get_real_col(target)
			if needed != -1:
				inventory_component.use(needed)



func toggle():
	if visible:
		hide()
	else:
		show()
func get_real_col(index : int) -> int:
	var current_col : int = 0
	for x in range(inventory_component.inventory.size()):
		if inventory_component.inventory[x].slot != null:
			if current_col == index:
				return x
			else:
				current_col += 1
	return -1

#renders the inventory
func _on_inventory_component_inventory_changed() -> void:
	item_list.clear()
	for inv_slot in inventory_component.inventory:
		if inv_slot.slot != null:
			item_list.add_item(inv_slot.slot.item_name)
			item_list.add_item(str(inv_slot.quantity))
			item_list.add_item("  X")
