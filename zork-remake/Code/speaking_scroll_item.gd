extends Item

class_name SpeakingScroll

func use():
	Events.scroll_used.emit()
