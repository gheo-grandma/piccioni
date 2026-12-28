class_name Score
extends Control

@onready var human_score = $HumanScore
@onready var piccioni_score = $PiccioniScore


var humans : int = 0
var piccioni : int = 0

func _ready():
	GlobalEvents.update_scores.connect(team_scored)
	update_score()


func update_score():
	human_score.text = str(humans)
	piccioni_score.text = str(piccioni)

func team_scored(_human : int = 0, _piccioni : int = 0):
	humans = _human
	piccioni = _piccioni
	update_score()
