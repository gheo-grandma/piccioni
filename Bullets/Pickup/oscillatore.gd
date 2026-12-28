extends Node3D
class_name Oscillatore

@export var actor : Node3D

var starting_delta : float = 0.0
@export var amplitude : float = 2.0
@export var speed : float = 0.05

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	starting_delta += delta
	var current = sin(starting_delta / amplitude) * speed
	actor.global_position.y += current
