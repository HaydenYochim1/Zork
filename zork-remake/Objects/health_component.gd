extends Node2D
class_name HealthComponent

@export var MAX_HEALTH: int = 2
var health: int


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	health = MAX_HEALTH
	pass # Replace with function body.

func damage(attack: Attack):
	health -= attack.damage
	if health <= 0:
		print("you died")
		health = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
