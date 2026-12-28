extends Resource
class_name PickupStats

@export_group("General")
@export var name : String 
@export var bullet_type : BulletsData
@export var bullet_scene : PackedScene

@export_group("Collisions")
@export_flags_3d_physics var pickup_layer
@export_enum("humans_group", "piccioni_group") var group : String
