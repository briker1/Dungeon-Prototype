extends Node

@export var playerScene : PackedScene = load("res://scenes/Player/player.tscn")
@export_range(1,100) var enemy_to_rooms_perc : int
var stats : StatsComponent
var equipement : EquipementComponent
var finished : bool = false
var attempts := 0

signal map_is_valid

func _on_room_manager_map_generated() -> void:
	var nav_region = $roomManager/rooms
	var roomManager = $roomManager
	
	print("BEFORE BAKE:")
	print("Mesh: ", nav_region.navigation_mesh)
	print("RID: ", nav_region.get_rid())
	 
	nav_region.bake_navigation_mesh()
	await nav_region.bake_finished
	for i in 5:
		await get_tree().physics_frame
		
	print("AFTER BAKE:")
	print("Mesh: ", nav_region.navigation_mesh)
	print("Vertices: ", nav_region.navigation_mesh.get_vertices().size())
	print("Polygons: ", nav_region.navigation_mesh.get_polygon_count())
	

	
	var rid = nav_region.get_rid()

	print("SERVER MESH:")
	print("NavigationServer3D.region_get_navigation_mesh(rid) this method doesnt exist")
	print("SERVER BOUNDS:")
	print(NavigationServer3D.region_get_bounds(rid))
	if attempts > 20:
		return
	if not validate_dungeon():
		attempts += 1
		#get_tree().reload_current_scene()
		for child in nav_region.get_children():
			child.free()
		roomManager._ready()
		return
	finished = true
	map_is_valid.emit()
	

func _on_map_is_valid() -> void:
	
	var spawnPoint = $roomManager/rooms/SpawnPoint
	var PlayerNode = playerScene.instantiate()
	add_enemies()
	PlayerNode.position = spawnPoint.position 
	add_child.call_deferred(PlayerNode)

func add_enemies() -> void :
	var enemy_spawners = get_tree().get_nodes_in_group("enemySpawner")
	var enemy_rooms_count = enemy_spawners.size() * enemy_to_rooms_perc / 100 
	var current_room
	while enemy_rooms_count != 0:
		current_room = enemy_spawners.pick_random()
		current_room.Spawn_enemies()
		enemy_spawners.erase(current_room)
		enemy_rooms_count -= 1
		
func validate_dungeon() -> bool:
	var nav_region = $roomManager/rooms
	var nav_map = nav_region.get_navigation_map()
	var agent_node = Node3D.new()
	var nav_agent = NavigationAgent3D.new()
	agent_node.add_child(nav_agent)
	add_child(agent_node)
	
	for room in nav_region.get_children():
		nav_agent.target_position = room.position
		if not nav_agent.is_target_reachable():
			agent_node.queue_free()
			print(false)
			return false
	print(true)
	agent_node.queue_free()
	return true

	
func _process(_delta: float) -> void:
	#if finished:
		#stats = get_node("Player").get_node("StatsComponent")
		#equipement = get_node("Player").get_node("EquipementComponent")
		#%Label.text = """%d FPS (%.2f mspf)
#
#Currently rendering:
#%d objects
#%dK primitive indices
#%d draw calls
#""" % [
	#Engine.get_frames_per_second(),
	#1000.0 / Engine.get_frames_per_second(),
	#RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TOTAL_OBJECTS_IN_FRAME),
	#roundi(RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TOTAL_PRIMITIVES_IN_FRAME) * 0.001),
	#RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TOTAL_DRAW_CALLS_IN_FRAME),
#]
		#var armor : String = ""
		#var weapon : String = ""
		#if equipement.armor_slot != null:
			#armor = equipement.armor_slot.item_name
		#if equipement.weapon_slot != null:
			#weapon = equipement.weapon_slot.item_name
		#%Label2.text = """
#
#STATS:
#%d ATTACK
#%d HEALTH
#%d DEFENSE
#%d MANA
#%f SPEED
#%d STAMINA
#EQUIPEMENT:
#%s ARMOR
#%s WEAPON
#""" % [
	#stats.total_attack,
	#stats.total_health,
	#stats.total_defense,
	#stats.total_mana,
	#stats.total_speed,
	#stats.total_stamina,
	#armor,
	#weapon
#]
	pass
