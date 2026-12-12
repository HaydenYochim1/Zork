extends Area2D
@export var speed = 100 # How fast the mob will move (pixels/sec).


var screen_size # Size of the game window.
var playerPosition
#@onready var player = get_node("../Player")
@onready var player = get_tree().get_first_node_in_group("Player")
var target = Vector2(self.position.x, self.position.y)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.global_position = self.global_position
	
	get_parent().global_position = get_parent().global_position.move_toward(target, speed * delta)
	
	
	choose_new_target()
	#player.global_position
	
#Idle motion
func choose_new_target() -> void:
	OS.delay_msec(1000)
	var direction = randi() % 4
	match direction:
		0:
			target = global_position + Vector2(200, 0)
		1:
			target = global_position + Vector2(-200, 0)
		2:
			target = global_position + Vector2(0, 200)
		3:
			target = global_position + Vector2(0, -200)
