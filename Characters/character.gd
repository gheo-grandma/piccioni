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
	
	# inizializzo la UI, questo perché nil ready del root avviene dopo, quindi non c'è ancora il collegamento dei segnali
	ammo_count.update_count(weapon_manager.ammo_count, weapon_manager.max_count)


func _physics_process(_delta):
	move_and_slide()


func _hit_me():
	queue_free()

	
func _picked_up_weapon(_weapon_data : PickupStats):
	active_bullet = _weapon_data.bullet_scene
	weapon_manager.reload_ammo(_weapon_data.bullet_type)
	
