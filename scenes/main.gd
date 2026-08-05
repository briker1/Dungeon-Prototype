extends Node

@export var playerScene : PackedScene = load("res://scenes/Player/player.tscn")
var stats : StatsComponent
var equipement : EquipementComponent

func _on_room_manager_map_generated() -> void:
	var spawnPoint = $roomManager/rooms/SpawnPoint
	var PlayerNode = playerScene.instantiate()
	PlayerNode.position = spawnPoint.position 
	add_child.call_deferred(PlayerNode)
	
func _process(_delta: float) -> void:
	stats = get_node("Player").get_node("StatsComponent")
	equipement = get_node("Player").get_node("EquipementComponent")
	%Label.text = """%d FPS (%.2f mspf)

Currently rendering:
%d objects
%dK primitive indices
%d draw calls
""" % [
	Engine.get_frames_per_second(),
	1000.0 / Engine.get_frames_per_second(),
	RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TOTAL_OBJECTS_IN_FRAME),
	roundi(RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TOTAL_PRIMITIVES_IN_FRAME) * 0.001),
	RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TOTAL_DRAW_CALLS_IN_FRAME),
]
	var armor : String = ""
	var weapon : String = ""
	if equipement.armor_slot != null:
		armor = equipement.armor_slot.item_name
	if equipement.weapon_slot != null:
		weapon = equipement.weapon_slot.item_name
	%Label2.text = """

STATS:
%d ATTACK
%d HEALTH
%d DEFENSE
%d MANA
%f SPEED
%d STAMINA
EQUIPEMENT:
%s ARMOR
%s WEAPON
""" % [
	stats.total_attack,
	stats.total_health,
	stats.total_defense,
	stats.total_mana,
	stats.total_speed,
	stats.total_stamina,
	armor,
	weapon
]
