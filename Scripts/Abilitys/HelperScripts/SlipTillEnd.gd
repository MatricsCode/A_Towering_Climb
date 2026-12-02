extends HelperScript

func _helper_ready():
	player.current_state = player.States.OVERIDDEN
	player.main_vars.other_vars.can_switch = false
	player.main_vars.other_vars.ability_overide = true
	player.reset_abilities.emit()
	player.velocity.x = player._get_sprite_rotation() * data.get(0)
