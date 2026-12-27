extends Node3D

func _on_hurt_box_body_entered(body):
	print("CHECK COLLISIONI")
	if is_in_group("humans_group"):
		if body.is_in_group("piccione_bullets"):
			body.queue_free()
			
			# assegno anche punto ai piccioni
			_bullet_point()
			
	if is_in_group("piccioni_group"):
		if body.is_in_group("human_bullets"):
			body.queue_free()
			_bullet_point()


func _bullet_point():
	print("BULLET HIT ME")
	queue_free()
