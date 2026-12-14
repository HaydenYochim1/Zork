class_name DataSaver extends Resource

@export var rooms: Dictionary

@export var current_scene_path: String 

@export var inventory: Inventory

@export var player_health: int

@export var collected_trophies: Array[ItemResource]

## Game-wide flags (flag name -> true).
@export var flags: Dictionary = {}
