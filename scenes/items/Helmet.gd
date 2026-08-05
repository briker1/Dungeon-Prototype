class_name Armor
extends item

@export var defenseBonus : int


func use(user) -> bool:
	print("here")
	var equipement : EquipementComponent = user.get_node("EquipementComponent")
	print(equipement)
	if equipement:
		if equipement.equipe(self):
			print("used")
			return true
	return false
