extends Timer
@export var actor : CharacterBody3D


func _on_timeout():
	var _max : int = actor.spawn_points.size()
	var spawn_point : Marker3D = actor.spawn_points[randi() % _max]
	actor.global_position = spawn_point.global_position
	actor._init_character()
