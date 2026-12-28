extends Control
class_name AmmoCount

@onready var display : Label = $Count

signal cannot_shoot
signal can_shoot

var current_count : int = 1
var max_count : int = 1

func _ready():
	_reset_ammo_count(5)
	
	
## Cambia il max count dell'arma corrente
func _reset_ammo_count(_new_value : int):
	max_count = _new_value
	current_count = _new_value + 1
	_update_ammo_count()
	can_shoot.emit()
	

## Aggiorna il current sul max
func _update_ammo_count():
	current_count -= 1
	
	if current_count <= 0:
		current_count = 0
		cannot_shoot.emit()
		
	display.text = str(current_count) + " / " + str(max_count)
		
