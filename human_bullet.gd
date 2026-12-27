class_name HumanBullet

extends RigidBody3D

@export var bullet_speed : float = 10.0
@onready var timer : Timer = $AutoDestroy

var direction : Vector3

func _ready():
	timer.timeout.connect(_destroy_me)

func _physics_process(_delta):
	move_and_collide(direction)

## CREATE del bullet per istanziare il vettore con la direzione da seguire
func create(_direction : Vector3, _starting_pos : Vector3):
	direction = _direction
	global_position = _starting_pos
	print("HUMAN BULLET DIRECTION " + str(_direction))

## Autodistruzione dopo X secondi per evitare di saturare la CPU
func _destroy_me():
	print("TIMEOUT BULLET!")
	queue_free()
