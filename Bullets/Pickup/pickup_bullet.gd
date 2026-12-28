extends Area3D
class_name PickupBullet

@export var pickup_data : PickupStats
var my_group : String


# Called when the node enters the scene tree for the first time.
func _ready():
	collision_layer = pickup_data.pickup_layer
	collision_mask = pickup_data.pickup_layer
	my_group = pickup_data.group


func _on_body_entered(body):
	if body.is_in_group(my_group):
		queue_free()
		#if body.has_method("_picked_up_bullet"):
		#	body._picked_up_bullet(pickup_data.bullet_type.max_ammo)
	if body.has_method("_picked_up_weapon"):
		body._picked_up_weapon(pickup_data)
