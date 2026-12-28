extends Node3D

## serve a mostrare che il character è stato colpito
class_name ShotMarker

@export var actor : CharacterBody3D

func _process(_delta):
	visible = actor.is_shot
