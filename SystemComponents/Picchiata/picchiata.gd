extends Node
class_name Picchiata

@export var actor : CharacterBody3D


func start_picchiata():
	if not actor.is_picchiata_active:
		return
		
	actor.is_picchiata_active = true
	
