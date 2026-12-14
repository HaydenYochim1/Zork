extends Control

signal submitted(text: String)

@onready var line_edit: LineEdit = $LineEdit

func _ready() -> void:
	line_edit.max_length = 20
	line_edit.text_submitted.connect(_on_text_submitted)
	line_edit.text_changed.connect(_on_text_changed)
	line_edit.grab_focus.call_deferred()

func _on_text_changed(new_text: String) -> void:
	var full := new_text.length() >= line_edit.max_length
	var caret_color := Color(0, 0, 0, 0) if full else Color.BLACK
	line_edit.add_theme_color_override("caret_color", caret_color)

func _on_text_submitted(text: String) -> void:
	submitted.emit(text)
	if (text.to_lower() == "take me back to 1977"):
		OS.shell_open("https://iplayif.com/?story=http%3A%2F%2Fwww.ifarchive.org%2Fif-archive%2Fgames%2Fzcode%2Fzdungeon.z5")
		get_tree().quit()
	queue_free()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		queue_free()
