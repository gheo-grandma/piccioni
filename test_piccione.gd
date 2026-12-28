extends Node3D

@export var hurtbox : HurtBox

func _ready():
	hurtbox.was_hit.connect(_hit_me)


func _hit_me():
	queue_free()
