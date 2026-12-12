extends Area2D
@export var speed = 200 # How fast the mob will move (pixels/sec).


var screen_size # Size of the game window.
var playerPosition
#@onready var player = get_node("../Player")
@onready var player = get_tree().get_first_node_in_group("Player")
var target := Vector2(self.position.x, self.position.y)

var angle


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size

	choose_new_target()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.global_position = self.global_position
	
	get_parent().global_position = get_parent().global_position.move_toward(target, speed * delta)
	self.global_position = global_position.move_toward(target, speed * delta)
	
	
	#idle movement
	var random = randi() % 400
	if random == 1:
		choose_new_target()
	rotation = angle
	get_parent().rotation = angle
	
	
	#player.global_position
	
	
	
#Idle motion
func choose_new_target() -> void:
	var randx = (randi() % 10 - 5) * (speed / 10)
	var randy = (randi() % 10 - 5) * (speed / 10)
	target = global_position + Vector2(randx, randy)
	
	angle = Vector2(target.y,target.x).angle() - Vector2(self.position.x, self.position.y).angle()
	print(angle)
	rotation = angle
	get_parent().rotation = angle
	#print(angle_rad)
	#print(rad_to_deg(angle_rad))
