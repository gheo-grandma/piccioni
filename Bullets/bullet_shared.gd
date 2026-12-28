class_name HumanBullet

extends RigidBody3D

#@export var bullet_speed : float = 10.0
@export var bullet_data : BulletsData
@onready var timer : Timer = $AutoDestroy

var direction : Vector3

func _ready():
	timer.timeout.connect(_destroy_me)
	collision_layer = bullet_data.bullet_layer
	collision_mask = bullet_data.bullet_mask

func _physics_process(_delta):
	pass
	#move_and_collide(direction)

## CREATE del bullet per istanziare il vettore con la direzione da seguire
func create(_direction : Vector3, _starting_pos : Vector3):
	direction = _direction
	global_position = _starting_pos
	linear_velocity = _direction.normalized() * bullet_data.speed

## Autodistruzione dopo X secondi per evitare di saturare la CPU
func _destroy_me():
	queue_free()
