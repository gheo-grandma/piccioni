extends Area3D
class_name HurtBox

@export var hurtbox_data : HurtBoxData
@export var actor : Node3D

signal was_hit

func _ready():
	collision_layer = hurtbox_data.hurt_layer
	collision_mask = hurtbox_data.hurt_mask


func _on_body_entered(body):
	#print("CHECK COLLISIONE")
	if actor.is_in_group("humans_group") and body.is_in_group("piccione_bullets") and not actor.is_shot:
		actor.is_shot = true
		#print("HUMAN HIT BY PICCIONE")
		GlobalEvents.scored_point.emit(0, 1)
		was_hit.emit()

	elif actor.is_in_group("piccioni_group") and body.is_in_group("human_bullets") and not actor.is_shot:
		actor.is_shot = true
		#print("PICCIONE HIT BY HUMAN")
		was_hit.emit()
		
	# rimuovo il proiettile
	if body.is_in_group("piccione_bullets") or body.is_in_group("human_bullets"):
		body.queue_free()
