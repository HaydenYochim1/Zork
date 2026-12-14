class_name Player extends CharacterBody2D

@export var speed := 300.0
@export var accel := 2000.0
@export var friction := 2000.0
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D


# I feel like we will eventually need a variable to prevent moving
# for when your in the inventory for example. 
var can_move = true
var lightDefaultState = false;

# prevents enemies from inflicting damage every single frame
var in_iframes = false
var itime: float

const KEYBIND_MENU = preload("res://Objects/keybind_menu.tscn")

var keybind_layer: CanvasLayer = null

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		toggle_keybind_menu()
		get_viewport().set_input_as_handled()

func toggle_keybind_menu() -> void:
	# already open: close it
	if keybind_layer != null:
		keybind_layer.queue_free()
		keybind_layer = null
		can_move = true
		return

	keybind_layer = CanvasLayer.new()
	keybind_layer.layer = 100
	var menu = KEYBIND_MENU.instantiate()
	keybind_layer.add_child(menu)
	add_child(keybind_layer)
	can_move = false

	menu.closed.connect(func():
		keybind_layer.queue_free()
		keybind_layer = null
		can_move = true
	)
var facing := "down"
const TEXT_BUBBLE = preload("res://Objects/text_bubble.tscn")
var bubble: Control = null

func _ready() -> void:
	if Global.inventory != null:
		global_position = Global.player_initial_map_position # set the players pos on scene load5
	if (!lightDefaultState):
		$PointLight2D.visible = false
		print(lightDefaultState)
	else:
		$PointLight2D.visible = true
	
		
	Events.scroll_used.connect(_on_scroll_used)

func _on_scroll_used() -> void:
	if is_instance_valid(bubble):
		return	
	
	bubble = TEXT_BUBBLE.instantiate()
	add_child(bubble)
	bubble.position = Vector2(30, -80)
	can_move = false
	bubble.submitted.connect(_on_bubble_submitted)
	bubble.tree_exited.connect(_on_bubble_closed)
	
func _on_bubble_submitted(text: String) -> void:
	print("player said: ", text)	

func _on_bubble_closed() -> void:
	can_move = true
	bubble = null

func _physics_process(delta: float) -> void:
	if not can_move:
		velocity = Vector2.ZERO	
		move_and_slide()
		return
			
	var input_direction := Input.get_vector("left", "right", "up", "down")
	update_animation(input_direction)

	if input_direction != Vector2.ZERO:
		velocity = velocity.move_toward(input_direction * speed, accel * delta)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, friction * delta)
			
	move_and_slide()
	
	# blink if just took damage
	if in_iframes:
		itime += delta
		
		if int(100 * itime) % 10 < 5 :
			hide()
		else:
			show()
			
		if itime >= 3.0:
			in_iframes = false
			show()
func toggle_light():
	$PointLight2D.visible = !$PointLight2D.visible
	lightDefaultState = !lightDefaultState
	print(lightDefaultState)

func _on_hurt_box_area_entered(area: Area2D):
	if in_iframes:
		return
	#TODO: Check if area entered is enemy damage box
	return # remove this when enemies are added
	Global.player_health -= 1
	in_iframes = true
	itime = 0.0
	
	
func update_animation(dir: Vector2) -> void:
	if dir != Vector2.ZERO:
		if abs(dir.x) > abs(dir.y):
			facing = "right" if dir.x > 0 else "left"
		else:
			facing = "down" if dir.y > 0 else "up"
			
		sprite.play("walk_" + facing)
	else:
		sprite.animation = "walk_" + facing
		sprite.stop()
		sprite.frame = 1	
	
