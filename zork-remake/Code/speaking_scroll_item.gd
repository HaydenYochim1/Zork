extends Item

class_name SpeakingScroll

func use():
	print("speaking")
	Global.room_data[get_tree().current_scene.scene_file_path].on_item_use(id)
	queue_free()
