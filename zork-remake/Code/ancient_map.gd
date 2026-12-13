class_name AncientMap extends Item

func use():
	Global.map_in_use = true
	for n in get_tree().current_scene.get_children():
		if n is Arrow:
			n.show()
	queue_free()
