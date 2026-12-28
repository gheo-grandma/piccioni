class_name MouseRotation
extends Node

# sensitivity da 1 a 100, faccio X / 10000
@export var sensitivity : float = 16.0
@export var my_camera : Camera3D
@export var actor : CharacterBody3D

var mouse_locked : bool = true

# Called when the node enters the scene tree for the first time.
func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	my_camera.rotation.x = clamp(my_camera.rotation.x, -1, 1)
	
	#debug
	if Input.is_action_just_pressed("debug"):
		match mouse_locked:
			true:
				mouse_locked = false
				Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
			false:
				mouse_locked = true
				Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _input(event):
	return
	if event is InputEventMouseMotion:
		#my_camera.rotate(Vector3.UP, event.relative.x * sensitivity / 10000 * -1)
		#my_camera.rotate_object_local(Vector3.RIGHT, event.relative.y * sensitivity / 10000)
		
		if my_camera != null:
			my_camera.rotate_x(event.relative.y * sensitivity / 10000 * -1)
		
		# assegno la stessa rotazione anche al player o character body 3d che lo comanda
		if actor != null:
			actor.rotate_y(-event.relative.x * sensitivity / 10000)
			
func apply_look(mouse_delta : Vector2):
	#if mouse_delta != Vector2.ZERO:
		#print("MOUSE LOOK! %s" % [mouse_delta])
	if my_camera:
		my_camera.rotate_x(-mouse_delta.y * sensitivity / 10000)
	if actor:
		actor.rotate_y(-mouse_delta.x * sensitivity / 10000)
	
