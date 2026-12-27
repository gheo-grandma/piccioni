extends Node

@export var actor : CharacterBody3D
@export var human_bullet : PackedScene
@export var my_camera : Camera3D

func _ready():
	pass
	
func _process(delta : float):
	if Input.is_action_just_pressed("shoot"):
		var direction : Vector3 = -my_camera.global_transform.basis.z
		var bullet = actor.active_bullet.instantiate()
		bullet.create(direction, my_camera.global_position + direction * 0.5)
		add_child(bullet)
