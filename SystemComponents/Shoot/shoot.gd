extends Node
class_name ShootComponent

@export var actor : CharacterBody3D
@export var my_camera : Camera3D
@export var weapon_manager : WeaponManager

signal has_shot

func _ready():
	pass
	
func _process(_delta : float):
	return
	if Input.is_action_just_pressed("shoot") and actor.can_shoot and weapon_manager.can_shoot():
		var direction : Vector3 = -my_camera.global_transform.basis.z
		var bullet = actor.active_bullet.instantiate()
		add_child(bullet)
		bullet.create(direction, my_camera.global_position + direction * 0.5)
		has_shot.emit()

func apply_shoot():
	if actor.can_shoot and weapon_manager.can_shoot():
		var direction : Vector3 = -my_camera.global_transform.basis.z
		var bullet = actor.active_bullet.instantiate()
		add_child(bullet)
		bullet.create(direction, my_camera.global_position + direction * 0.5)
		has_shot.emit()
