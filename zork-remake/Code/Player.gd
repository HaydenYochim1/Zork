class_name Player extends CharacterBody2D

@export var speed := 300.0
@export var accel := 2000.0
@export var friction := 2000.0

# I feel like we will eventually need a variable to prevent moving
# for when your in the inventory for example. 
var can_move = true
var lightDefaultState = false;
func _ready() -> void:
	if Global.inventory != null:
		global_position = Global.player_initial_map_position # set the players pos on scene load5
	if (!lightDefaultState):
		$PointLight2D.visible = false
		print(lightDefaultState)
	else:
		$PointLight2D.visible = true
func _physics_process(delta: float) -> void:
	
	if not can_move:
		velocity = Vector2.ZERO	
		move_and_slide()
		return
			
	var input_direction := Input.get_vector("left", "right", "up", "down")

	if input_direction != Vector2.ZERO:
		velocity = velocity.move_toward(input_direction * speed, accel * delta)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, friction * delta)
			
	move_and_slide()
func toggle_light():
	$PointLight2D.visible = !$PointLight2D.visible
	lightDefaultState = !lightDefaultState
	print(lightDefaultState)
