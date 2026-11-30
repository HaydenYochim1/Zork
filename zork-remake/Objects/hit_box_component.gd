extends Area2D
class_name HitBoxComponent

@export var health: HealthComponent
@export var sprite: Node2D


func damage(attack: Attack):
	if health:
		health.damage(attack)
		if sprite:
			sprite.modulate = Color(1,0,0,1)
			await(1000)
			sprite.modulate = Color(1,1,1,1)



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
