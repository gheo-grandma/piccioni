class_name JumpComponent
extends Node

@export var jump_speed : float = 20.2
@export var actor : CharacterBody3D
@export var gravity : float = 2.0

signal is_jumping(value)

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

func _physics_process(delta):
	if not actor.is_on_floor():
		actor.velocity.y -= gravity
		is_jumping.emit(true)
	if Input.is_action_just_pressed("action") and actor.is_on_floor():
		actor.velocity.y = jump_speed
		is_jumping.emit(true)
