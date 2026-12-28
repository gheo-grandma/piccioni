extends Area3D
class_name HurtBox

@export var hurtbox_data : HurtBoxData
@export var actor : Node3D

signal was_hit

func _ready():
	collision_layer = hurtbox_data.hurt_layer
	collision_mask = hurtbox_data.hurt_mask


func _on_body_entered(body):
	print("CHECK COLLISIONE")
	if actor.is_in_group("humans_group") and body.is_in_group("piccione_bullets"):
		print("HUMAN HIT BY PICCIONE")
		was_hit.emit()

	elif actor.is_in_group("piccioni_group") and body.is_in_group("human_bullets"):
		print("PICCIONE HIT BY HUMAN")
		was_hit.emit()
		
	if body.is_in_group("piccione_bullets") or body.is_in_group("human_bullets"):
		body.queue_free()
