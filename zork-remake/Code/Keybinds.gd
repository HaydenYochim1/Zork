class_name Keybinds extends Node

const SAVE_PATH := "user://keybinds.cfg"

const REBINDABLE = ["left", "right", "up", "down", "inventory", "use", "drop"]

func _ready() -> void:
	load_binds()

func save_binds() -> void:
	var cfg := ConfigFile.new()
	for action in REBINDABLE:
		var events := InputMap.action_get_events(action)
		if events.size() > 0:
			cfg.set_value("keys", action, events[0])
	cfg.save(SAVE_PATH)

func load_binds() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(SAVE_PATH) != OK:
		return
	for action in REBINDABLE:
		if cfg.has_section_key("keys", action):
			InputMap.action_erase_events(action)
			InputMap.action_add_event(action, cfg.get_value("keys", action))

func rebind(action: String, event: InputEvent) -> void:
	InputMap.action_erase_events(action)
	InputMap.action_add_event(action, event)
	save_binds()
