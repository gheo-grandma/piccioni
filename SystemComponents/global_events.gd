extends Node
class_name Global

signal scored_point(humans : int, piccioni : int)
signal update_scores
signal game_stopped

var human_score : int = 0
var piccioni_score : int = 0
var match_running : bool = true

func _ready():
	scored_point.connect(_update_score)
	game_stopped.connect(stop_match)
	
func start_match():
	human_score = 0
	piccioni_score = 0
	match_running = true
	_update_score(0, 0)
	
func _update_score(humans : int, piccioni : int):
	if not is_match_running():
		return
		
	human_score += humans
	piccioni_score += piccioni
	update_scores.emit(human_score, piccioni_score)

func stop_match():
	match_running = false


func is_match_running() -> bool:
	return match_running


func new_match():
	get_tree().reload_current_scene()
	start_match()


func _process(_delta):
	if not is_match_running() and Input.is_action_just_pressed("debug"):
		new_match()
