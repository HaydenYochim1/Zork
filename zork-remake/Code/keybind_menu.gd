extends Control

signal closed

@onready var rows: VBoxContainer = %Rows

var waiting_action := ""
var buttons := {}
var keybinds = Keybinds.new()
func _ready() -> void:
	for action in keybinds.REBINDABLE:
		var row := HBoxContainer.new()

		var label := Label.new()
		label.text = action.capitalize()
		label.custom_minimum_size.x = 150

		var button := Button.new()
		button.custom_minimum_size.x = 150
		button.pressed.connect(_start_listening.bind(action))

		row.add_child(label)
		row.add_child(button)
		rows.add_child(row)
		buttons[action] = button

	%ResetButton.pressed.connect(_on_reset)
	%BackButton.pressed.connect(_on_back)
	_refresh_all()

func _start_listening(action: String) -> void:
	waiting_action = action
	buttons[action].text = "press a key..."

func _input(event: InputEvent) -> void:
	if waiting_action == "":
		return
	if event is InputEventKey and event.pressed and not event.echo:
		get_viewport().set_input_as_handled()
		if event.keycode != KEY_ESCAPE:   # Escape cancels
			_assign(waiting_action, event)
		waiting_action = ""
		_refresh_all()

func _assign(action: String, event: InputEvent) -> void:
	var old_events := InputMap.action_get_events(action)
	var old_event = old_events[0] if old_events.size() > 0 else null

	# if another action already uses this key, give it our old key
	for other in keybinds.REBINDABLE:
		if other == action:
			continue
		var other_events := InputMap.action_get_events(other)
		if other_events.size() > 0 and other_events[0].is_match(event):
			if old_event != null:
				keybinds.rebind(other, old_event)
			else:
				InputMap.action_erase_events(other)

	keybinds.rebind(action, event)

func _refresh_all() -> void:
	for action in keybinds.REBINDABLE:
		var events := InputMap.action_get_events(action)
		if events.size() > 0:
			buttons[action].text = events[0].as_text().replace(" (Physical)", "")
		else:
			buttons[action].text = "unbound"

func _on_reset() -> void:
	InputMap.load_from_project_settings()
	if FileAccess.file_exists(keybinds.SAVE_PATH):
		DirAccess.remove_absolute(ProjectSettings.globalize_path(keybinds.SAVE_PATH))
	_refresh_all()

func _on_back() -> void:
	closed.emit()
	queue_free()
