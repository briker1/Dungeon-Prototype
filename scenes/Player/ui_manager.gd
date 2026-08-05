extends Node


func is_ui_active() -> bool:
	for child in get_children():
		if child.visible: return true
	return false
	

func toggle_ui(ui_name: String):
	var ui_element = get_node(ui_name)
	if ui_element != null: ui_element.toggle()
