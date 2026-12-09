extends Area2D
@export var speed = 400 # How fast the mob will move (pixels/sec).
var screen_size # Size of the game window.
var playerPosition
#@onready var player = get_node("../Player")
@onready var player = get_tree().get_first_node_in_group("player")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var playerPosition = player.global_position #player position
	var enemyPosition = self.global_position #own position
	var direction =  playerPosition - enemyPosition #get difference pointing toward player
	var heading = direction.normalized() #normalize
	var velocity = Vector2.ZERO #define velocity vector
	velocity = heading * speed
	global_position += velocity * delta
