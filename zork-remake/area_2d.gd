extends Area2D
@export var speed = 200 # How fast the mob will move (pixels/sec).


var screen_size # Size of the game window.
var playerPosition
#@onready var player = get_node("../Player")
@onready var player = get_tree().get_first_node_in_group("Player")
var target := Vector2(self.position.x, self.position.y)

@export var lowLimX = 100
@export var upLimX = 100
@export var lowLimY = 100
@export var upLimY = 100

var center = Vector2(self.position.x, self.position.y)

var angle

var can_move = true

var in_iframes = false
var itime: float

var health = 3

@onready var sprite: AnimatedSprite2D = $"../AnimatedSprite2D"
var facing := "down"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size

	choose_new_target()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.global_position = self.global_position
	
	update_animation(target - get_parent().global_position)
	
	get_parent().global_position = get_parent().global_position.move_toward(target, speed * delta)
	self.global_position = global_position.move_toward(target, speed * delta)
	
	
	#idle movement
	var random = randi() % 300
	if random == 1:
		choose_new_target()
	#rotation = angle
	#get_parent().rotation = angle
	look_at(target - self.position)
	
	if in_iframes:
		itime += delta
		
		if int(100 * itime) % 10 < 5 :
			get_parent().hide()
		else:
			get_parent().show()
			
		if itime >= 3.0:
			in_iframes = false
			get_parent().show()
	
	#player.global_position
	
	
func _on_hurt_box_area_entered(area: Area2D):
	if in_iframes:
		return
	#TODO: Check if area entered is enemy damage box
	health -= 1
	in_iframes = true
	itime = 0.0

#Idle motion
func choose_new_target() -> void:
	var randx = (randi() % 10 - 5) * (speed / 10)
	var randy = (randi() % 10 - 5) * (speed / 10)
	
	var candidate =  global_position + Vector2(randx, randy)
	
	#see if new target location is inside boundary. Circle from orign
	if (candidate.x > (center.x - lowLimX) || candidate.x < (center.x + upLimX) || candidate.y > (center.y - lowLimY) || candidate.y < (center.y + upLimY)) :
		target = candidate
	else:
		candidate = null
	
	angle = (Vector2(target.y,target.x) - Vector2(self.position.x, self.position.y)).angle()
	print(angle)
	#rotation = angle
	#get_parent().rotation = angle
	#print(angle_rad)
	#print(rad_to_deg(angle_rad))
	
func update_animation(dir: Vector2) -> void:
	if dir.length() > 2.0:
		if abs(dir.x) > abs(dir.y):
			facing = "right" if dir.x > 0 else "left"
		else:
			facing = "down" if dir.y > 0 else "up"
		sprite.play("walk_" + facing)
	else:
		sprite.animation = "walk_" + facing
		sprite.stop()
		sprite.frame = 1
