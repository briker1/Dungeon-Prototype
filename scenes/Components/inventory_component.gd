extends Node
class_name InventoryComponent

@export var inventory_cols := 10
enum INVENTORY { 
	EMPTY
}
signal inventory_changed
var inventory : Array[Inventory_slot]

func _ready() -> void:
	for x in range(inventory_cols):
		inventory.append(Inventory_slot.new())
		
		
func add(add_item : item) -> bool:
	if add_item:
		for x in range(inventory_cols):
			if inventory[x].slot == add_item and inventory[x].quantity < add_item.item_max_stack:
				inventory[x].quantity += add_item.quantity
				inventory_changed.emit()
				return true
		for x in range(inventory_cols):
			if inventory[x].slot == null:
				inventory[x].slot = add_item
				inventory[x].quantity += add_item.quantity
				inventory_changed.emit()
				return true
	return false
	
func remove(index : int) -> void:
	if index >= 0 and index < inventory_cols:
		#this variable works for avoiding empty slots translation from ui index to inventory index
		if inventory[index] != null:
			inventory[index].slot = null
			inventory[index].quantity = 0
			inventory_changed.emit()
	
func use(item_col : int)-> void:
	if item_col >= 0 and item_col < inventory_cols:
		#this variable works for avoiding empty slots translation from ui index to inventory index
		if inventory[item_col].slot != null:
			if inventory[item_col].slot.use(owner):
				inventory[item_col].quantity -= 1
			if inventory[item_col].quantity == 0:
				remove(item_col)
			inventory_changed.emit()
	#the use function returns a true if the item is used and fasle if not
	
