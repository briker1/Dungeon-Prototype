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
	_dungeon_pattren(startRoomPos)
	
	
func _print_dungeon() -> void:
	var temp : String
	temp = "Dungeon" 
	for x in _dimensions.x:
		temp += "\n" 
		for y in _dimensions.y:
			temp += str(dungeon[x][y])
	print(temp)
	
func _dungeon_pattren(startPos : Vector2i ) -> void:
	var current_room : Vector2i = startPos
	var new_room_position : Vector2i = Vector2.ZERO
	var rooms_count : int = 0
	var next_room_direction : int = -1
	var previous_room_direction : int = -1
	var current_room_type = roomtypes.ROOM
	var valid_pos : bool
	
	while rooms_count != rooms_max_count :
		print("Outer loop")
		valid_pos = false
		while next_room_direction in range(4) or not valid_pos :
			print("Inner loop")
			if attempts > 100 : 
				push_error("Couldnt find a valid tile")
				break
			attempts += 1
			
			next_room_direction = randi_range(directions.UP,directions.RIGHT)
			new_room_position = current_room + DirectionVectors[next_room_direction]
			
			if new_room_position.x >= _dimensions.x or new_room_position.x < 0 or new_room_position.y >= _dimensions.y or new_room_position.y < 0 :
				valid_pos = false
				print("check one")
			else: 
				valid_pos = true
				print("check two")
			if valid_pos:
				if dungeon[new_room_position.x][new_room_position.y] != roomtypes.EMPTY:
					valid_pos = false
					print("check three")
			var temp = next_room_direction + 2
			if temp > 3:
				temp -= 4
				print("print four")
			if previous_room_direction == temp :
				valid_pos = false
				
			#four lock check
			var tiles_count : int = 0
			for i in range(4):
				var tiles_check_pos : Vector2 = current_room + DirectionVectors[i]
				if tiles_check_pos.x >= _dimensions.x or tiles_check_pos.x < 0 or tiles_check_pos.y >= _dimensions.y or tiles_check_pos.y < 0:
					tiles_count += 1
				else:
					if dungeon[tiles_check_pos.x][tiles_check_pos.y] != roomtypes.EMPTY :
						tiles_count += 1
			if tiles_count == 4 :
				print("lock")
				get_tree().paused = true
		if rooms_count == rooms_max_count - 1 :
			current_room_type = roomtypes.END
		dungeon[new_room_position.x][new_room_position.y] = current_room_type
		previous_room_direction = next_room_direction
		current_room = new_room_position
		rooms_count += 1
