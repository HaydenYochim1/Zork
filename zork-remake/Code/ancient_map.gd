class_name AncientMap extends Item

func _ready():
	super._ready()
	if Global.collected_trophies.size() >= 19:
		show()
	else:
		hide()
		
func use():
	Global.map_in_use = true
	for n in get_tree().current_scene.get_children():
		if n is Arrow:
			n.show()
	queue_free()
