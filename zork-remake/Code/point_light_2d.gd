extends PointLight2D

@export var Lantern = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	show()
	pass # Replace with function body.
func _toggleLight() -> void:
	if (Lantern):
		print("toggle")
		Lantern == false;
		hide()
	else:
		print("toggle")
		Lantern == true;
		show()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
