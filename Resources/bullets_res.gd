class_name BulletsData

extends Resource

@export_group("General")
@export_enum("human_bullets", "piccione_bullets") var bullet_group : String = "human_bullets"
@export var bullet_name : String = "Sasso"
# aggiungi icona 
# aggiungi mesh/material

@export_group("Bullet stats")
@export var speed : float = 0.0
@export var max_ammo : int = 1
@export var cooldown_sec : float = 1.0

@export_group("Collisions")
@export_flags_3d_physics var bullet_layer: int
@export_flags_3d_physics var bullet_mask: int
