@icon("uid://v408336inb8o")
extends Control
class_name AmmoCount

@onready var display : Label = $Count

func update_count(_current : int, _max : int):
	display.text = "%d / %d" % [_current, _max]
		
