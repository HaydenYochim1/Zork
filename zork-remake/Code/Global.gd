extends Node

enum PlayerFacingDecrection {
	NORTH = 0,
	EAST = 1,
	SOUTH = 2,
	WEST = 3
}



var defult_player_spawn:= Vector2.ZERO

# The players spwan location and facing direction in the map when loaded.
var player_initial_map_position = Vector2(defult_player_spawn) #TODO: have this update to the last player posision in the save file and if new save, update to spwaning pos.
var player_initial_facing_direction = PlayerFacingDecrection.NORTH

# ---------------------------------------------------------------------------
# Flags:
# ---------------------------------------------------------------------------
signal flag_changed(flag_name: String, value: bool)
var flags: Dictionary

## Turns a flag on (or off if value is false).
func set_flag(flag_name: String, value: bool = true) -> void:
	
	# if null or empty void
	if flag_name == "": 
		return
		
	# Check if true
	var was_set := flags.has(flag_name)
	if value:
		flags[flag_name] = true
	else:
		flags.erase(flag_name)
	if was_set != value:
		flag_changed.emit(flag_name, value)

## Turns a flag off.
func clear_flag(flag_name: String) -> void:
	set_flag(flag_name, false)

## True if the flag is currently on.
func has_flag(flag_name: String) -> bool:
	return flags.has(flag_name)

## True only if EVERY flag in the list is on. An empty list returns true.
func has_all_flags(flag_names: Array) -> bool:
	for flag_name in flag_names:
		if not flags.has(flag_name):
			return false
	return true
	
# ---------------------------------------------------------------------------
# Saving / loading
# ---------------------------------------------------------------------------

# TODO: Remove var loading_zone_id below when it has been deprocated fully.
var loading_zone_id: int = -1

# Dictionary to keep track of data in each room
var room_data: Dictionary = {}

# track inventory and health between rooms
var inventory: Inventory
var player_health: int

# keep track of trophies put in case, map use afterwards
var collected_trophies: Array[ItemResource]
var map_in_use: bool

func start(path: String = "") -> String:
	# if no path, start new save file by initializing room_data
	if path == "":
		
		if inventory != null:
			return "res://Areas/Above Ground/ White House Outside.tscn"
		
		inventory = Inventory.new()
		player_health = 3
		
		initialize_room_data("res://Areas/")
		map_in_use = false
		
		return "res://Areas/Above Ground/ White House Outside.tscn"
	# if there is a path, load save data into room_data
	else:
		var save_data := ResourceLoader.load(path, "DataSaver") as DataSaver
		room_data = save_data.rooms
		inventory = save_data.inventory
		player_health = save_data.player_health
		collected_trophies = save_data.collected_trophies
		flags = save_data.flags
		return save_data.current_scene_path
	
func initialize_room_data(path: String):
	var files = ResourceLoader.list_directory(path)
	for file in files:
		if file.substr(file.length()-1,1) == "/":
			initialize_room_data(path + file)
		else:
			room_data[path + file] = RoomSaveData.new()
		
func save(save_path: String, scene_path: String) -> void:
	var save_data: DataSaver
	if FileAccess.file_exists(save_path):
		save_data = ResourceLoader.load(save_path, "DataSaver") as DataSaver
	else:
		save_data = DataSaver.new()
		save_data.inventory = Inventory.new()
	
	save_data.current_scene_path = scene_path
	save_data.rooms = room_data
	save_data.inventory = inventory
	save_data.player_health = player_health
	save_data.collected_trophies = collected_trophies
	save_data.flags = flags
	ResourceSaver.save(save_data, save_path)
