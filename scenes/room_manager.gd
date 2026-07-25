extends Node3D

@export var _dimensions : Vector2i = Vector2i(7,5)
var dungeon : Array 
@export var rooms_max_count : int = 10
var attempts = 0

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
	_dungeon_builder()
	_print_dungeon()

func _dungeon_builder() -> void:
	startRoomPos.x = randi_range(0,_dimensions.x - 1)
	startRoomPos.y = randi_range(0,_dimensions.y - 1)
	for x in _dimensions.x:
		dungeon.append([])
		for y in _dimensions.y:
			if Vector2i(x,y) == startRoomPos:
				dungeon[x].append(roomtypes.START)
			else: 
				dungeon[x].append(roomtypes.EMPTY)
	_dungeon_pattren(startRoomPos,0)
	
	
func _print_dungeon() -> void:
	var temp : String
	temp = "Dungeon" 
	for x in _dimensions.x:
		temp += "\n" 
		for y in _dimensions.y:
			temp += str(dungeon[x][y])
	print(temp)
	
func _dungeon_pattren(currentRoom : Vector2i ,count : int) -> bool:
	var previous_direction : Vector2i = Vector2i.ZERO
	var current_room : Vector2i = currentRoom
	var rooms_count : int = count
	var next_room_pos : Vector2i
	var room_direction : Vector2i
	
	room_direction = DirectionVectors[randi_range(0,3)]
	next_room_pos = current_room + room_direction
	previous_direction = next_room_pos - current_room
	
	print("attempt : ",rooms_count)
	print(currentRoom)
	print(previous_direction)
	if rooms_count == rooms_max_count :
		return false
	if (next_room_pos.x >= _dimensions.x or next_room_pos.x < 0 or next_room_pos.y >= _dimensions.y or next_room_pos.y < 0) and room_direction == previous_direction :
		return false
	if dungeon[next_room_pos.x][next_room_pos.y] != 0:
		return false
	if not _dungeon_pattren(next_room_pos,rooms_count + 1) :
		dungeon[currentRoom.x][currentRoom.y] = roomtypes.EMPTY
		_dungeon_pattren(currentRoom,rooms_count - 1 )
		return false
	else :
		if rooms_count == rooms_max_count - 1:
			dungeon[next_room_pos.x][next_room_pos.y] = roomtypes.END
			return false
		else:
			dungeon[next_room_pos.x][next_room_pos.y] = roomtypes.ROOM
			_dungeon_pattren(next_room_pos,rooms_count + 1)
			return true
