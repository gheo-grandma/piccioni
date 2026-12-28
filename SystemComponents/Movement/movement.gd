@icon("uid://6pm8hgf2evo1")
class_name MoveComponent
extends Node

@export var actor : CharacterBody3D

### Movement variables
@export var speed : float = 10.0
@export var run_multiplier : float = 1.2
@export var flight_speed : float = 500.0

signal is_moving(value : bool)

func _physics_process(_delta):
	return
	# prendo la direzione dal controller
	var input_dir = Input.get_vector("a", "d", "w", "s")
	
	# Calcolo la direzione orientata rispetto a dove GUARDA l'Actor 
	var direction = (actor.global_transform.basis * Vector3(input_dir.x, 0, input_dir.y)) 
	direction.y = 0.0 # Impedisce al movimento orizzontale di far "volare" il player direction = direction.normalized()
	
	
	# se non è nulla mi muovo
	if direction != Vector3.ZERO:
		
		# determino se sto scattanto
		var _speed : float = speed
		
		# scatto per umani
		if Input.is_action_pressed("run") and actor.is_in_group("humans_group"):
			_speed = speed * run_multiplier
			
		actor.velocity.x = direction.x * _speed 
		actor.velocity.z = direction.z * _speed
		
		# oriento il player verso dove vado
		#actor.look_at(actor.global_position + direction, Vector3.UP)
		is_moving.emit(true)
		
		# faccio oscillare il player su e giù
		#if actor.is_on_floor():
			#actor.velocity.y = 0.4
	else:
		actor.velocity.x = lerp(actor.velocity.x, 0.0, 0.1)
		actor.velocity.z = lerp(actor.velocity.z, 0.0, 0.1)
		is_moving.emit(false)
	#actor.move_and_slide()
	

func apply_move(input_dir: Vector2, running: bool):
	# uso l'input dell'actor command
	var direction = (actor.global_transform.basis * Vector3(input_dir.x, 0, input_dir.y))
	var current_speed = speed
	
	# se il character è stato colpito, non si può più muovere
	if actor.is_shot:
		speed = 0
	
	# se l'actor command mi dice che sto correndo, corro
	if running and actor.is_in_group("humans_group"):
		current_speed *= run_multiplier
	
	# imposto la velocity dell'actor
	actor.velocity.x = direction.x * current_speed
	actor.velocity.z = direction.z * current_speed


func apply_picchiata(input_dir: Vector3):
	# uso l'input dell'actor command
	var direction = (Vector3(input_dir.x, input_dir.y, input_dir.z))
	var current_speed = speed * 1.9
	
	# se il character è stato colpito, non si può più muovere
	if actor.is_shot:
		speed = 0
	
	# imposto la velocity dell'actor
	actor.velocity.x = direction.x * current_speed
	actor.velocity.y = direction.y * current_speed
	actor.velocity.z = direction.z * current_speed
