class_name JumpComponent
extends Node

@export var jump_speed : float = 20.2
@export var actor : CharacterBody3D
@export var gravity : float = 2.0

signal is_jumping(value)

func _physics_process(_delta):
	return
	if not actor.is_on_floor():
		actor.velocity.y -= gravity
		is_jumping.emit(true)
	if Input.is_action_just_pressed("action") and actor.is_on_floor():
		actor.velocity.y = jump_speed
		is_jumping.emit(true)

func apply_jump(do_it : bool):
	if not actor.is_on_floor():
		actor.velocity.y -= gravity
		is_jumping.emit(true)
		
	if do_it and actor.is_on_floor():
		actor.velocity.y += jump_speed
		is_jumping.emit(true)
