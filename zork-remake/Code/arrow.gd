class_name Arrow extends Node2D

func _ready():
	if Global.map_in_use:
		show()
	else:
		hide()
