extends Node3D

@export var _dimensions : Vector2i = Vector2i(5,7)
@export var _branches : int = 3
@export var branche_size : Vector2i = Vector2i(1,7)
var dungeon : Array 
@export var rooms_max_count : int = 10
var attempts = 0

var branch_candidates : Array
var rng = RandomNumberGenerator.new()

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
	print("seed : ",rng.seed) 
	_dungeon_builder()
	_print_dungeon()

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
	
