class_name item
extends Resource

@export var item_name : String
@export var quantity : int
@export var rarity : RARITY
@export var item_max_stack : int

enum RARITY {
	COMMON,
	UNCOMMON,
	RARE,
	EPIC,
	LEGENDARY
}

func use(user) -> bool:
	print("use item default")
	return false
