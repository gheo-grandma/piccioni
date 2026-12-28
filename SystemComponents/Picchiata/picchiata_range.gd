extends Area3D

@export var item : PickupBullet

func _on_body_entered(body):
	if body.is_in_group("piccioni_group"):
		# faccio partire la picchiata
		if body.closest_for_picchiata != Vector3.ZERO:
			body.closest_for_picchiata = item.global_position


func _on_body_exited(body):
	if body.is_in_group("piccioni_group"):
		body.closest_for_picchiata = Vector3.ZERO
