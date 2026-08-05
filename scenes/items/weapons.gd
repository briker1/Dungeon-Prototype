class_name Weapon
extends item

@export var Attack : int 


func use(user) -> bool:
	var equipement : EquipementComponent = user.get_node("EquipementComponent")
	if equipement:
		if equipement.equipe(self):
			return true
	return false
			
