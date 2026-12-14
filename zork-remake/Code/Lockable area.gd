@tool
class_name LockableArea extends Area2D
## Shared base for Portal and Teleporter.

## Emitted when the player touches the area but required flags are missing.
signal locked_attempt
## Emitted when the player successfully uses the area (after flags are updated).
signal used

@export_group("Door Flags")

## Flags that must ALL be on before this works.
@export var required_flags: Array[String] = []

## Flags turned ON when the player uses this.
@export var set_flags_on_use: Array[String] = []

## Flags turned OFF when the player uses this (for one-way doors).
@export var clear_flags_on_use: Array[String] = []

@export_group("Collider")
## Collider size. Re-builds the CollisionShape2D whenever it changes.
@export var size := Vector2(32, 32):
	set(value):
		size = value
		_update_shape()
@export_group("")

func _ready() -> void:
	_update_shape()


## Rebuilds the child CollisionShape2D as a rectangle of `size`.
func _update_shape() -> void:
	var collision := get_node_or_null("CollisionShape2D") as CollisionShape2D
	if collision == null:
		push_error("ERROR: %s CollisionShape2D not found or is missing. Cannot update collider shape" % name)
		return
	var rect := RectangleShape2D.new()
	rect.size = size
	collision.shape = rect


## True if any required flag is not on yet.
func is_locked() -> bool:
	return not Global.has_all_flags(required_flags)


## Call when the player touches the area. Returns true if they may pass,
func try_open() -> bool:
	if is_locked():
		locked_attempt.emit()
		return false
	for flag_name in set_flags_on_use:
		Global.set_flag(flag_name)
	for flag_name in clear_flags_on_use:
		Global.clear_flag(flag_name)
	used.emit()
	return true
