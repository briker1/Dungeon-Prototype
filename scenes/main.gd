extends Node

@export var playerScene : PackedScene = load("res://scenes/Player/player.tscn")
@export_range(1,100) var enemy_to_rooms_perc : int
@export_range(1,100) var chests_to_rooms_perc : int
var stats : StatsComponent
var equipement : EquipementComponent
var finished : bool = false
var attempts := 0
@export var enemy_max_count : int = 0
@export var enemy_min_count : int = 0
@export var chests_max_count : int = 0
@export var chests_min_count : int = 0
@export var key_item : item
@onready var healthBar = %HealthUi
var healthbarprog : float = 0.0
var healthbarShader : ShaderMaterial


signal map_is_valid

func _win() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	get_tree().paused = true
	%WinScreen.show()
func _restart() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
	%WinScreen.hide()
func _lost() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	get_tree().paused = true
	%"Win Message".text = "You Lost"
	%WinScreen.show()
func _on_room_manager_map_generated() -> void:
	var nav_region = $roomManager/rooms
	var roomManager = $roomManager
	
	 
	nav_region.bake_navigation_mesh()
	await nav_region.bake_finished
	for i in 5:
		await get_tree().physics_frame
		

	

	if not validate_dungeon():
		attempts += 1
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
	add_chests()
	PlayerNode.position = spawnPoint.position
	add_child.call_deferred(PlayerNode)
	$Loading.hide()

func add_enemies() -> void :
	var enemy_spawners = get_tree().get_nodes_in_group("enemySpawner")
	var enemy_rooms_count = enemy_spawners.size() * enemy_to_rooms_perc / 100
	var current_room
	while enemy_rooms_count != 0 and not enemy_spawners.is_empty():
		current_room = enemy_spawners.pick_random()
		if current_room.owner.can_have_enemies:
			current_room.max_enemy_count = enemy_max_count
			current_room.min_enemy_count = enemy_min_count
			current_room.Spawn_enemies()
			enemy_spawners.erase(current_room)
			enemy_rooms_count -= 1
func add_chests() -> void :
	var chest_spawners = get_tree().get_nodes_in_group("chestSpawner")
	var chest_rooms_count = chest_spawners.size() * 1
	var current_room
	var key_placed : bool = false
	while not key_placed:
		current_room = chest_spawners.pick_random()
		if current_room.owner.can_have_enemies and current_room:
			current_room.max_chest_count = chests_max_count
			current_room.min_chest_count = chests_min_count
			current_room.Spawn_chests(key_item)
			key_placed = true
		chest_spawners.erase(current_room)
		chest_rooms_count -= 1
	while chest_rooms_count != 0 and not chest_spawners.is_empty():
		current_room = chest_spawners.pick_random()
		if current_room.owner.can_have_enemies:
			current_room.max_chest_count = chests_max_count
			current_room.min_chest_count = chests_min_count
			current_room.Spawn_chests()
		chest_spawners.erase(current_room)
		chest_rooms_count -= 1
			
func validate_dungeon() -> bool:
	var spawnPoint = $roomManager/rooms/SpawnPoint
	var nav_region = $roomManager/rooms
	var agent_node = Node3D.new()
	var nav_agent = NavigationAgent3D.new()
	agent_node.position = spawnPoint.position
	agent_node.add_child(nav_agent)
	add_child(agent_node)
	
	for room in nav_region.get_children():
		nav_agent.target_position = room.position
		if not nav_agent.is_target_reachable():
			agent_node.queue_free()
			return false
	agent_node.queue_free()
	return true
func _ready() -> void:
	healthbarShader = healthBar.material
	process_mode = Node.PROCESS_MODE_PAUSABLE
	
func _process(delta: float) -> void:
	if finished:
		%Objective.text = "OBJECTIVE FIND THE KEY IN THE CHESTS AND EXIT"
		var healthcom = get_node("Player").get_node("HealthComponent")
		if healthbarShader and healthcom:
			healthbarprog = lerpf(healthbarprog,float(healthcom.health)/float(healthcom.max_health),delta * 10)
			healthbarShader.set_shader_parameter("fV",healthbarprog)
		stats = get_node("Player").get_node("StatsComponent")
		equipement = get_node("Player").get_node("EquipementComponent")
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


func _on_button_pressed() -> void:
	%ClickSound.play()
	_restart()


func _on_quit_pressed() -> void:
	%ClickSound.play()
	get_tree().quit()
