class_name ItemManager extends Node2D

const LANTERN_SCENE = preload("res://inventory/lantern.tscn")

# all items and their id's will be stored in here
var items: Dictionary = {
	0: Item.new("res://Assets/item_placeholder.jpg"),
	1: SpeakingScroll.new("res://Assets/speaking_scroll_sprite.png"),
	2: LANTERN_SCENE.instantiate()
}

var item_names: Dictionary = {
	0: "Placeholder",
	1: "Speaking Scroll",
	2: "Lantern"
}

func load_items() -> void:
	var root_path = get_tree().current_scene.scene_file_path
	if !(root_path in Global.room_data.keys()):
		print("Warning: this scene is not in the proper location, move it for full functionality!")
		return

	var room_save_data = Global.room_data[root_path]
	var claimed: Array = []

	for item_data in room_save_data.items_in_room:
		var id := int(item_data.x)
		var spot := Vector2(item_data.y, item_data.z)

		# reuse a hand-placed item with this id instead of spawning a twin
		var existing: Item = null
		for node in get_tree().current_scene.get_children():
			if node is Item and node.id == id and not claimed.has(node):
				existing = node
				break
		if existing:
			claimed.append(existing)
			existing.global_position = spot
			continue

		var item_to_add = LANTERN_SCENE.instantiate() if id == 2 else items[id]
		item_to_add.global_position = spot
		item_to_add.name = item_names[id]
		item_to_add.id = id
		get_tree().current_scene.add_child.call_deferred(item_to_add)
	
func remove_items():
	var root_path = get_tree().current_scene.scene_file_path
	var room_save_data = Global.room_data[root_path]
	for node in get_tree().current_scene.get_children():
		if node is Item:
			var item = node as Item
			if room_save_data.find_item_in_room(item.id) < 0:
				node.queue_free()
