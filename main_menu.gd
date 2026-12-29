extends Node






func _on_new_game_pressed() -> void:
	%ClickSound.play()
	get_tree().change_scene_to_file("res://scenes/main.tscn")


func _on_quit_pressed() -> void:
	%ClickSound.play()
	get_tree().quit()
