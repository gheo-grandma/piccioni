## Con questa leggo tutti gli input del player
class_name EmptyInput
extends InputSource

var mouse_delta : Vector2 = Vector2.ZERO
func read_commands() -> ActorCommands:
	var cmd : ActorCommands = ActorCommands.new()
	
	# determino se posso ricevere gli input
	if not GlobalEvents.is_match_running():
		return cmd

	# leggo tutti gli input del player
	cmd.move_dir = Vector2.ZERO
	cmd.run_held = false
	cmd.jump_pressed = false
	cmd.flight_axis = 0.0
	cmd.shoot_pressed = false
	cmd.look_delta = Vector2.ZERO
	cmd.picchiata_pressed = false
	cmd.can_catch = false

	return cmd
