@tool
extends LockableArea

@export_group('Portal Settings')

## Scene to load.
@export_file("*.tscn") var next_scene_path: String

## Where the player appears in the next scene (read from Global by the next scene).
@export var spawn_player_at: Vector2

## Which way the player faces on arrival.
@export var player_spawn_Direction: Global.PlayerFacingDecrection


## Hands the spawn info to Global, then switches scenes.
func change_level() -> void:
	if next_scene_path == "":
		push_error("Next scene path is not set in the Inspector!")
		return
	Global.player_initial_map_position = spawn_player_at
	Global.player_initial_facing_direction = player_spawn_Direction
	if get_tree().change_scene_to_file(next_scene_path) != OK:
		push_error("Error Scene change failed on object Portal.")


## Connected to body_entered. Does nothing if required flags are missing.
func _on_body_entered(body: Node2D) -> void:
	if not try_open():
		return
	change_level()
