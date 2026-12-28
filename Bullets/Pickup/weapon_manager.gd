@icon("uid://3745hvxbhps6")

extends Node
class_name WeaponManager

var ammo_count : int = 0
var max_count : int = 0
@export var current_weapon : BulletsData

signal changed_count(current : int, max : int)

func _ready():
	reload_ammo(current_weapon)

## Refil massimo dell'arma sostituendo quella già in possesso
func reload_ammo(_weapon : BulletsData):
	current_weapon = _weapon
	max_count = current_weapon.max_ammo
	ammo_count = current_weapon.max_ammo
	changed_count.emit(ammo_count, max_count)

## Dice se posso sparare e aggiorna il conteggio
func can_shoot() -> bool:
	if ammo_count > 0:
		ammo_count -= 1
		changed_count.emit(ammo_count, max_count)
		return true
	return false
