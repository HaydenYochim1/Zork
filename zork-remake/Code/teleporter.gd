@tool
extends LockableArea

@export_group('Teleporter Settings')

## The player node. If left empty, whichever body touched the area is moved.
@export var player: CharacterBody2D

## Destination in global coordinates.
@export var teleport_player_to: Vector2




func teleport(body: Node2D) -> void:
	var target: Node2D = player if player != null else body
	if target == null:
		push_error("No player to teleport in the Teleporter!")
		return
	target.global_position = teleport_player_to


## Connected to body_entered. Does nothing if required flags are missing.
func _on_body_entered(body: Node2D) -> void:
	if not try_open():
		return
	teleport(body)
