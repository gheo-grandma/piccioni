extends CharacterBody3D

@export_group("General")
@export var hurtbox : HurtBox
@export var spawn_timer : Timer
@export var spawn_points : Array[Marker3D] = []

@export_group("Weapon Management")
@export var active_bullet : PackedScene
@export var ammo_count : AmmoCount
@export var shoot : ShootComponent
@export var weapon_manager : WeaponManager

@export_group("Input Management")
@export var input_cmd : InputSource
@export var movement : MoveComponent
@export var mouse_rot : MouseRotation
@export var jump : JumpComponent
@export var flight : FlightComponent
@export var picchiata : Picchiata

var can_shoot : bool = true

var is_shot : bool = false
var initial_bullet : PackedScene
var initial_weapon : BulletsData
var closest_for_picchiata : Vector3  = Vector3.ZERO # per piccioni
var is_picchiata_active : bool = false

func _ready():
	hurtbox.was_hit.connect(_hit_me)
	if ammo_count : 
		weapon_manager.changed_count.connect(ammo_count.update_count)
	
	# inizializzo la UI, questo perché nil ready del root avviene dopo, quindi non c'è ancora il collegamento dei segnali
	if ammo_count:
		ammo_count.update_count(weapon_manager.ammo_count, weapon_manager.max_count)
		
	# lo prendo per ricreare il character
	initial_bullet = active_bullet
	initial_weapon = weapon_manager.current_weapon

# per reinizializzare il character allo spawn, riparto con le sue munizioni e l'arma in mano all'inizio del match
func _init_character():
	active_bullet = initial_bullet
	weapon_manager.current_weapon = initial_weapon
	weapon_manager.ammo_count = weapon_manager.current_weapon.max_ammo
	weapon_manager.max_count = weapon_manager.ammo_count
	if ammo_count:
		ammo_count.update_count(weapon_manager.ammo_count, weapon_manager.max_count)
	
	is_shot = false
	# riposiziono ad un marker casuale per lo spawn qui sotto, ma non ho ancora il codice

func _physics_process(_delta):
	if input_cmd:
		var comand = input_cmd.read_commands()
		if movement:
			if not is_picchiata_active:
				movement.apply_move(comand.move_dir, comand.run_held)
			
		if picchiata:
			if comand.picchiata_pressed and closest_for_picchiata != Vector3.ZERO:
				is_picchiata_active = true
				
			if is_picchiata_active:
				var _direction : Vector3 = global_position.direction_to(closest_for_picchiata)
	
				movement.apply_picchiata(_direction)
				if is_on_floor():
					is_picchiata_active = false
			
		if jump:
			jump.apply_jump(comand.jump_pressed)
			
		if flight:
			if not is_picchiata_active:
				flight.apply_flight(comand.flight_axis)
			
		if shoot:
			if comand.shoot_pressed and not is_picchiata_active:
				shoot.apply_shoot()
			
		if mouse_rot and not is_picchiata_active:
			mouse_rot.apply_look(comand.look_delta)
			
		move_and_slide()


func _hit_me():
	is_shot = true
	is_picchiata_active = false
	spawn_timer.start()

	
func _picked_up_weapon(_weapon_data : PickupStats):
	active_bullet = _weapon_data.bullet_scene
	weapon_manager.reload_ammo(_weapon_data.bullet_type)
	
