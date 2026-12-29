extends Area3D

var door_open : bool = false

signal door_opened
signal win

func _on_area_entered(area: Area3D) -> void:
	if area is PickUpComponent and not door_open:
		for items in area.owner.InventoryCom.inventory:
			if items.slot:
				if items.slot.item_name == "Key":
					door_opened.emit()
					return
		$NoKeyMessage.show()
		$MessageTimer.start()
	
func _ready() -> void:
	var main = get_parent().get_parent().get_parent()
	win.connect(main._win)

func _on_message_timer_timeout() -> void:
	$NoKeyMessage.hide()


func _on_door_opened() -> void:
	$AnimationPlayer.play("open")
	
	
func door_state_set() -> void:
	door_open = true

func _on_door_enter_body_entered(body: Node3D) -> void:
	if body.is_in_group("player") and door_open == true:
		win.emit()
		
