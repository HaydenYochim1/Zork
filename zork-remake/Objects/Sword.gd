extends Node2D

class_name Weapon


@onready var sprite: Sprite2D = $Sprite2D
@onready var anim: AnimationPlayer = $AnimationPlayer
@onready var shape: CollisionShape2D = $CollisionShape2D

signal attack_ended


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	
	pass # Replace with function body.

func _on_area_entered(area: Area2D) -> void:
	if area is HitBoxComponent:
		var hitbox := area as HitBoxComponent
		var attack := Attack = Attack.new()
		attack.damage = 1
		hitbox.damage(attack)
		
		
func start_attack():
	visible = true
	set("monitoring", true)
	
	if get_global_mouse_position().x - global_position.x > 0:
		anim.play("attack_right")
	else:
		anim.play("attack_left")
		
func end_attack():
	visible = false
	set("monitoring", false)
	
	attack_ended.emit()

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	end_attack()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
