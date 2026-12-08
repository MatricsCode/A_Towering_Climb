extends Interactable

var speed := 50

func _interactable_ready(data : Dictionary) -> void:
	position = data.get("Position")
	print(area.get_signal_connection_list("body_entered"))
	
	if !data.is_empty():
		target = data.get(0)
		speed = data.get(1)
	
	_stick_to_ground()

func _player_entered(player : Player):
	print("player entered")
	
	var trigger_effects = _check_abilities(player)
	
	for i in trigger_effects.keys():
		effects.get(i).set_process_mode(PROCESS_MODE_INHERIT)
		effects.get(i).count = trigger_effects.get(i)
