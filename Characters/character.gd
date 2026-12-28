extends CharacterBody3D

@export var active_bullet : PackedScene
@export var hurtbox : HurtBox
@export var ammo_count : AmmoCount
@export var shoot : ShootComponent

var can_shoot : bool = true

func _ready():
	hurtbox.was_hit.connect(_hit_me)
	shoot.has_shot.connect(ammo_count._update_ammo_count)
	ammo_count.cannot_shoot.connect(_cant_shoot)
	ammo_count.can_shoot.connect(_can_shoot)

func _physics_process(_delta):
	move_and_slide()


func _hit_me():
	queue_free()


func _cant_shoot():
	can_shoot = false
	
func _can_shoot():
	can_shoot = true


func _picked_up_bullet(_ammo_count : int):
	ammo_count._reset_ammo_count(_ammo_count)
