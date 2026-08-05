class_name StatsComponent
extends Node

signal Stats_update

@export var Equipement : EquipementComponent

@export var BaseHealth : int = 100
@export var BaseDefense : int = 0
@export var BaseAttack : int = 10
@export var BaseMana : int = 50
@export var BaseSpeed : float = 5.0
@export var BaseStamina : int = 100

var total_health : int
var total_defense : int
var total_attack : int
var total_mana : int
var total_speed : float
var total_stamina : float

func _on_equipement_component_status_update() -> void:
	total_health = BaseHealth + Equipement.HealthBonus
	total_defense = BaseDefense + Equipement.DefenseBonus
	total_attack = BaseAttack + Equipement.AttackBonus
	total_mana = BaseMana + Equipement.ManaBonus
	total_speed = BaseSpeed + Equipement.SpeedBonus
	total_stamina = BaseStamina + Equipement.StaminaBonus
	Stats_update.emit()
