extends Control

@onready var timer : Timer = $Timer
@onready var display = $Display

var current_time : int = 60

func _ready():
	display.text = str(current_time)
	timer.timeout.connect(tick)

func tick():
	if current_time > 0:
		current_time -= 1
		display.text = str(current_time)
	else:
		timer.stop()
		GlobalEvents.game_stopped.emit()
