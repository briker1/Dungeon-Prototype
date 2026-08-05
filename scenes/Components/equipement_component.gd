class_name EquipementComponent
extends Node3D

signal status_changed
signal status_update
@export var invetory : InventoryComponent

var HealthBonus : int = 0
var DefenseBonus : int = 0
var AttackBonus : int = 0
var SpeedBonus : float = 0.0
var ManaBonus : int = 0
var StaminaBonus : int = 0

var weapon_slot : Weapon
var armor_slot : Armor

func _ready() -> void:
	status_changed.emit()

func equipe(target_item: item) -> bool:
	if invetory:
		if target_item is Weapon:
			if weapon_slot:
				invetory.add(weapon_slot)
				weapon_slot = target_item
			else:
				weapon_slot = target_item
			status_changed.emit()
			return true
		if target_item is Armor:
			if armor_slot:
				if invetory.add(armor_slot):
					armor_slot = target_item
			else:
				armor_slot = target_item
			status_changed.emit()
			return true
	return false


func _on_status_changed() -> void:
	if weapon_slot:
		AttackBonus = weapon_slot.Attack
	if armor_slot:
		DefenseBonus = armor_slot.defenseBonus
		print("Bonus after ",DefenseBonus)
	status_update.emit()
