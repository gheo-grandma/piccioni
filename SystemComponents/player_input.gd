## Con questa leggo tutti gli input del player
class_name PlayerInput
extends InputSource

var mouse_delta : Vector2 = Vector2.ZERO

func _unhandled_input(event: InputEvent):
	if event is InputEventMouseMotion:
		mouse_delta += event.screen_relative


func read_commands() -> ActorCommands:
	var cmd : ActorCommands = ActorCommands.new()
	
	# determino se posso ricevere gli input
	if not GlobalEvents.is_match_running():
		return cmd

	# leggo tutti gli input del player
	cmd.move_dir = Input.get_vector("a", "d", "w", "s")
	cmd.run_held = Input.is_action_pressed("run")
	cmd.jump_pressed = Input.is_action_just_pressed("jump")
	cmd.flight_axis = Input.get_axis("lower", "rise")
	cmd.shoot_pressed = Input.is_action_just_pressed("shoot")
	cmd.picchiata_pressed = Input.is_action_just_pressed("picchiata")
	cmd.can_catch = Input.is_action_just_pressed("cattura")
	cmd.look_delta = mouse_delta
	
	# resetto mouse delta
	mouse_delta = Vector2.ZERO

	return cmd
