class_name ItemManager extends Node2D

const LANTERN_SCENE = preload("res://inventory/lantern.tscn")

# all items and their id's will be stored in here
var items: Dictionary = {
	0: Item.new("res://Assets/item_placeholder.jpg"),
	2: LANTERN_SCENE.instantiate()
	1: SpeakingScroll.new("res://Assets/speaking_scroll_sprite.png"),
	10: Trophy.new("res://Assets/trophy_placeholder.png"),
	101: Trophy.new("res://Assets/brass_bauble.png"),
	102: Trophy.new("res://Assets/clockwork_canary.png"),
	103: Trophy.new("res://Assets/painting.png"),
	104: Trophy.new("res://Assets/crystal_trident.png"),
	105: Trophy.new("res://Assets/trunk_o_jewels.png"),
	106: Trophy.new("res://Assets/jade_figurine.png"),
	107: Trophy.new("res://Assets/saphire_bracelet.png"),
	108: Trophy.new("res://Assets/platinum_bar.png"),
	109: Trophy.new("res://Assets/gold_coffin.png"),
	110: Trophy.new("res://Assets/Egyptian_scepter.png"),
	111: Trophy.new("res://Assets/diamond.png"),
	112: Trophy.new("res://Assets/crystal_skull.png"),
	113: Trophy.new("res://Assets/pot_o_gold.png"),
	114: Trophy.new("res://Assets/jeweled_scarab.png"),
	115: Trophy.new("res://Assets/emerald.png"),
	116: Trophy.new("res://Assets/coin_bag.png"),
	117: Trophy.new("res://Assets/silver_chalice.png"),
	200: AncientMap.new("res://Assets/ancient_map.png"),
	118: Trophy.new("res://Assets/jeweled_egg.png"),
	119: Trophy.new("res://Assets/crystal_skull.png")
}

var item_names: Dictionary = {
	0: "Placeholder",
	1: "Speaking Scroll",
	2: "Lantern"
	0: "Placeholder",
	1: "Speaking Scroll",
	10: "Trophy",
	101: "Brass Bauble",
	102: "Clockwork Canary",
	103: "Beautiful Painting",
	104: "Crystal Trident",
	105: "Trunk of Jewels",
	106: "Jade Figurine",
	107: "Sapphire Bracelet",
	108: "Platinum Bar",
	109: "Gold Coffin",
	110: "Egyptian Scepter",
	111: "Huge Diamond",
	112: "Crystal Skull",
	113: "Pot of Gold",
	114: "Jeweled Scarab",
	115: "Large Emerald",
	116: "Bag of Coins",
	117: "Silver Chalice",
	200: "Ancient Map",
	118: "Jewel-Encrusted Egg",
	119: "Crystal Skull"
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
