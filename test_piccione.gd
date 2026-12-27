extends Node3D

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_hurt_box_body_entered(body):
	print("CHECK COLLISIONI")
	if body.is_in_group("human_bullets"):
		print("BULLET HIT ME")
		queue_free()
		body.queue_free()
