extends Node
class_name FlightComponent

@export var actor : CharacterBody3D
@export var flight_speed : float = 12.0

func _physics_process(_delta):
	return
	var altitudine : float = Input.get_axis("lower", "rise")
	
	if altitudine != 0.0:
		actor.velocity.y = altitudine * flight_speed
	else:
		actor.velocity.y = lerp(actor.velocity.y, 0.0, 0.1)

func apply_flight(altitudine : float):
	# se il piccione è stato colpito, lo lascio cadere a terra
	if actor.is_shot:
		altitudine = -1.0
		
	if altitudine != 0.0:
		actor.velocity.y = altitudine * flight_speed
	else:
		actor.velocity.y = lerp(actor.velocity.y, 0.0, 0.1)
