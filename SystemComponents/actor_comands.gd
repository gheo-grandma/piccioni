## interfaccia per determinare gli input premuti
class_name ActorCommands
extends RefCounted

var move_dir : Vector2= Vector2.ZERO
var run_held : bool = false
var jump_pressed : bool = false
var flight_axis : float = 0.0
var look_delta : Vector2 = Vector2.ZERO
var shoot_pressed : bool = false
var picchiata_pressed : bool = false
var can_catch : bool = false
