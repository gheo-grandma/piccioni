extends CharacterBody3D

@export var active_bullet : PackedScene
@export var hurtbox : HurtBox
@export var ammo_count : AmmoCount
@export var shoot : ShootComponent
@export var weapon_manager : WeaponManager

var can_shoot : bool = true

func _ready():
	hurtbox.was_hit.connect(_hit_me)
	weapon_manager.changed_count.connect(ammo_count.update_count)
	#shoot.has_shot.connect(ammo_count._update_ammo_count)
	#ammo_count.cannot_shoot.connect(_cant_shoot)
	#ammo_count.can_shoot.connect(_can_shoot)

func _physics_process(_delta):
	move_and_slide()


func _hit_me():
	queue_free()

	
func _picked_up_weapon(_weapon_data : PickupStats):
	active_bullet = _weapon_data.bullet_scene
	weapon_manager.reload_ammo(_weapon_data.bullet_type)
	
