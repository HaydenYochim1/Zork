extends Area2D

var fading = false

func _on_body_entered(body: Node2D) -> void:
	if !(body is CharacterBody2D):
		return
		
	var player = get_node("../Player")
	player.can_move = false
	fading = true
	var end_message = get_node("../EndMessage")
	end_message.modulate.a = 0;
	end_message.global_position = get_node("../Camera").global_position
	end_message.show()
	
	
func _process(delta: float) -> void:
	var end_message = get_node("../EndMessage")
	if fading:
		end_message.modulate.a = move_toward(end_message.modulate.a, 1, delta)
		if Input.is_action_pressed("reset"):
			if FileAccess.file_exists("user://savedata.tres"):
				DirAccess.remove_absolute("user://savedata.tres")
			
			Global.inventory = null
			get_tree().change_scene_to_file("res://Areas/Above Ground/White House Outside.tscn")
			
