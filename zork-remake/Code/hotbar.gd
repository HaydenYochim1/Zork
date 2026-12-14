class_name HotBar extends HBoxContainer

var inventory: Inventory
var slots: Array
var selected = 0

func _input(event):
	if not is_visible_in_tree(): return
	
	if event.is_action_pressed("use"):
		var selected_slot = inventory.slots[selected + find_offset()]
		if selected_slot.item:
			var itemmanager = get_node("../ItemManager")
			var item_to_use = itemmanager.items[selected_slot.item.id].duplicate(DUPLICATE_SCRIPTS)
				
			get_tree().current_scene.add_child(item_to_use)
			if !item_to_use.valid_use():
				item_to_use.queue_free()
				return
			if item_to_use is Trophy:
				inventory.remove_slot(selected_slot)
				item_to_use.id = selected_slot.item.id
				
			item_to_use.use()
			Global.room_data[get_tree().current_scene.scene_file_path].on_item_use(item_to_use.id)
	
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode in range(KEY_1, KEY_6):
			selected = event.keycode - KEY_1
			update()
		

func startup() -> void:
	inventory = Global.inventory
	slots = get_children()
	update()
	inventory.updated.connect(update)


func update():
	var offset = find_offset()
	for i in range(slots.size()):
		var inventory_slot: InventorySlot = inventory.slots[i + offset]
		slots[i].update_to_slot(inventory_slot)
		slots[i].set_selected(i == selected)
		
func find_offset():
	return inventory.slots.size() - slots.size()
