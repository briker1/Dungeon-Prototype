extends Node

@export var playerScene : PackedScene = load("res://scenes/Player/player.tscn")


func _on_room_manager_map_generated() -> void:
	var spawnPoint = $roomManager/rooms/SpawnPoint
	var PlayerNode = playerScene.instantiate()
	PlayerNode.position = spawnPoint.position 
	add_child.call_deferred(PlayerNode)
