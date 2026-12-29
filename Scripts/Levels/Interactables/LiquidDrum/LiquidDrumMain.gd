extends Interactable

var current_effect := -1

func _interactable_ready() -> void:
	position = data.get("Position")
	sprite.play("Full")
	_stick_to_ground()

func _player_entered(body : Player):
	var trigger_effects : Dictionary[int, int] = _check_abilities(body)
	
	for i in trigger_effects.keys():
		effects.get(i).set_process_mode(PROCESS_MODE_INHERIT)
		effects.get(i).count = trigger_effects.get(i)
		effects.get(i)._trigger(body)
