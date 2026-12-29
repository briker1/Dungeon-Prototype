extends Node3D

@export var _dimensions : Vector2i = Vector2i(15,15)
@export var _branches : int = 3
@export var branche_size : Vector2i = Vector2i(1,4)
@export var rooms_max_count : int = 20

@onready var rooms_start_pos = $rooms
@onready var spawn_point_scene = load("res://scenes/spawn_point.tscn")
@onready var EndDoor_Scene = load("res://scenes/exit_door.tscn")
@onready var room_scenes : Array = _room_loader(rooms_folder,"tscn")

signal Map_generated

@export var rooms_folder : String = "res://scenes/rooms/"
var branch_candidates : Array
var rng = RandomNumberGenerator.new()
var attempts = 0
var dungeon : Array 

const ROOMOFFSET = 20

enum roomtypes {
	EMPTY , ROOM , START , END
}
enum directions { 
	UP ,RIGHT ,DOWN ,LEFT 
}

var DirectionVectors = [ 
	Vector2i(0,1) ,
	Vector2i(1,0) ,
	Vector2i(0,-1) ,
	Vector2i(-1,0)
]

var startRoomPos : Vector2i

func _ready() -> void:
	dungeon.clear()
	branch_candidates.clear()
	startRoomPos = Vector2i.ZERO
	#resource loading 
	
	_dungeon_builder()
	_print_dungeon()
	_map_translation()
	Map_generated.emit()

func _dungeon_builder() -> void:
	startRoomPos.x = rng.randi_range(0,_dimensions.x - 1)
	startRoomPos.y = rng.randi_range(0,_dimensions.y - 1)
	for x in _dimensions.x:
		dungeon.append([])
		for y in _dimensions.y:
			if Vector2i(x,y) == startRoomPos:
				dungeon[x].append("S")
			else: 
				dungeon[x].append(roomtypes.EMPTY)
	_dungeon_pattern(startRoomPos,rooms_max_count,"C")
	_branches_create()
	
	
func _print_dungeon() -> void:
	var temp : String
	temp = "Dungeon" 
	for x in _dimensions.x:
		temp += "\n" 
		for y in _dimensions.y:
			if str(dungeon[x][y]) != "0":
				temp += str(dungeon[x][y])
			else: 
				temp += " "
	print(temp)
	
func _dungeon_pattern(currentRoom : Vector2i ,count : int, marker : String) -> bool:
	# end room marker
	if count == 1 and marker == "C":
		marker = "E"
	# reccursion end condition
	if count == 0 :
		return true
	
	var next_room_pos : Vector2i = currentRoom
	var room_direction : Vector2i
	# calculating direction
	room_direction = DirectionVectors[rng.randi_range(directions.UP,directions.LEFT)]
	# tries the first direction
	for i in 4:
		next_room_pos = currentRoom + room_direction
		if not (next_room_pos.x >= _dimensions.x or next_room_pos.x < 0 or next_room_pos.y >= _dimensions.y or next_room_pos.y < 0) and str(dungeon[next_room_pos.x][next_room_pos.y]) == str(0):
			#adds the room if the position is valid
			dungeon[next_room_pos.x][next_room_pos.y] = marker
			if marker == "C":
				branch_candidates.append(next_room_pos)
			#checks the next room reccursivley
			if _dungeon_pattern(next_room_pos,count - 1,marker):
				#returns the succes of the path finding
				return true
			else:
				#remove branch candidate if the room is removed
				branch_candidates.erase(next_room_pos)
				dungeon[next_room_pos.x][next_room_pos.y] = roomtypes.EMPTY
		#reverse the direction 90 degrees
		room_direction = Vector2i(room_direction.y,-room_direction.x)
	return false
	
	
	
func _branches_create() -> void:
	var branches_created : int = 1
	var canidate : Vector2i
	var current_branch_size : int
	
	while branches_created < _branches + 1 and branch_candidates.size():
		#picks a random size
		current_branch_size = rng.randi_range(branche_size.x,branche_size.y)
		#picks a random candidate
		canidate = branch_candidates.pick_random()
		#path finds a path from the canidate postion
		if _dungeon_pattern(canidate,current_branch_size,str(branches_created)):
			branch_candidates.erase(canidate)
			branches_created += 1
		else:
			branch_candidates.erase(canidate)
			
func _map_translation() -> void:
		var room
		var current_position : Vector2 = Vector2(rooms_start_pos.position.x,rooms_start_pos.position.z)
		var room_placed : bool = false
		
		for x in range(dungeon.size()):
			current_position.y = rooms_start_pos.position.z
			for y in range(dungeon[x].size()):
				room_placed = false
				if dungeon[x][y]:
					var needed_room = _neighbors_detection(Vector2i(x,y))
					#finding the needed room
	
					for room_model in room_scenes:
						if room_placed:
							break
						room = room_model.instantiate()
						for i in 4:
							if room.current_direction == needed_room:
								room.position = Vector3(current_position.x,0,current_position.y)
								room_placed = true
								if dungeon[x][y] == "E":
									var endDoor = EndDoor_Scene.instantiate()
									endDoor.position = room.position
									if i % 2 == 0 : 
										endDoor.rotate_y(PI / 2)
									rooms_start_pos.add_child(endDoor)
								if dungeon[x][y] == "S":
									var spawnPoint = spawn_point_scene.instantiate()
									spawnPoint.position = room.position
									spawnPoint.position.y += 1
									room.can_have_enemies = false
									rooms_start_pos.add_child(spawnPoint)
								rooms_start_pos.add_child(room)
								break
							room.current_direction = Vector4i(
								room.current_direction.w,
								room.current_direction.x,
								room.current_direction.y,
								room.current_direction.z
							)
							room.rotate_y(PI / 2)
					if not room_placed:
						room.free()
				current_position.y += ROOMOFFSET
			current_position.x += ROOMOFFSET		
		
func _neighbors_detection(Current_room : Vector2i) -> Vector4i:
	var check_direction : Vector2i = Vector2i(0,1)
	var next_room : Vector2i
	var room_neigbors : Vector4i = Vector4i.ZERO
	var neighbor_pos : Vector4i = Vector4i(1,0,0,0)
	for i in 4:
		next_room = Current_room + check_direction
		if room_neigbors.x + room_neigbors.y + room_neigbors.z + room_neigbors.w < 2 or randf() < 0.70:
			if not (next_room.x >= _dimensions.x or next_room.x < 0 or next_room.y >= _dimensions.y or next_room.y < 0) and str(dungeon[next_room.x][next_room.y]) != str(roomtypes.EMPTY) and (dungeon[next_room.x][next_room.y] in [dungeon[Current_room.x][Current_room.y],"C","S"] or dungeon[Current_room.x][Current_room.y] == "C"):
				room_neigbors += neighbor_pos
		neighbor_pos = Vector4i(neighbor_pos.w,neighbor_pos.x,neighbor_pos.y,neighbor_pos.z)
		check_direction = Vector2i(check_direction.y,-check_direction.x)
		if room_neigbors.x +room_neigbors.y + room_neigbors.z + room_neigbors.w == 1 and dungeon[Current_room.x][Current_room.y] in ["E","S"]:
			return room_neigbors
	
	if room_neigbors == Vector4i.ZERO:
		room_neigbors = _neighbors_detection(Current_room)
	return room_neigbors



func _room_loader(path : String,extension : String) -> Array:
	var rooms_array : Array = []
	var dir = ResourceLoader.list_directory(path)
	for file_name in dir:
		if file_name.get_extension() == extension:
			var file_path : String = path + file_name
			rooms_array.append(load(file_path))
	return rooms_array
	
func _add_enemy(pos : Vector3) -> void:
	var enemy_scene : PackedScene = load("res://scenes/enemies/enemy.tscn")
	var enemy_pos : Vector3 = Vector3(pos.x,1,pos.z)
	
	var enemy = enemy_scene.instantiate()
	enemy.position = enemy_pos
	$"..".add_child.call_deferred(enemy)
