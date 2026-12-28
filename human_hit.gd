extends Control
class_name PlayerHit

@export var actor : CharacterBody3D
@onready var piccione = $HumanHit/Piccione
@onready var human = $HumanHit/Human
@onready var display = $Text



func _process(_delta):
	visible = actor.is_shot
	
	if actor.is_in_group("humans_group"):
		piccione.visible = false
		display.text = "SCHITTATO! %s" % [actor.spawn_timer.time_left] 
		print("TIME TO RESPAWN: %s" % [actor.spawn_timer.time_left])
	
	if actor.is_in_group("piccioni_group"):
		human.visible = false
		display.text = "CATTURATO!"
