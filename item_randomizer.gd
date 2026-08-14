class_name ItemRandomizer
extends Node

var worldItem : PackedScene = load("uid://dtcqplk8rw0lu")

enum item_types {
	WEAPON,
	ARMOR,
	POTION,
}



func create_item(rarity : int = -1,quantity : int = 1,type : int = -1) -> PackedScene:
	var new_WorldItem = worldItem.instantiate()
	if not type in item_types.values():
		type = item_types.values().pick_random()
	var new_item : item
	if not rarity in item.RARITY:
		rarity = item.RARITY.values().pick_random()
	match type:
		item_types.WEAPON:
			new_item = Weapon.new()
			new_item.item_name = "%s Sword" % [
				["Knight","Goblin","Evil","Heavenly"].pick_random()
			]
			new_item.item_max_stack = 1
			new_item.quantity = 1
		item_types.ARMOR:
			new_item = Armor.new()
			new_item.item_name = "%s Armor" % [
				["Knight","Goblin","Evil","Heavenly"].pick_random()
			]
			new_item.item_max_stack = 1
			new_item.quantity = 1
		_:
			new_item = item.new()
			new_item.item_name = "item"
			new_item.item_max_stack = 1
			new_item.quantity = 1
	new_item.rarity = rarity
	set_stats(new_item)
	new_WorldItem.resource_refrence = new_item
	var scene := PackedScene.new()
	scene.pack(new_WorldItem)
	return scene




func set_stats(target_item : item):
	var stats : int = 10 #10 is base item stat
	stats = stats + stats * target_item.rarity
	if target_item is Weapon:
		target_item.Attack = stats
		return
	if target_item is Armor:
		target_item.defenseBonus = stats
		return
	else:
		return
	
