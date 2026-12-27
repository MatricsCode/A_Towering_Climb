extends HelperScript

var player_stats : Dictionary = {}
var active = true

func _helper_ready():
	data.get(0).player_exited.connect(_player_exited)
	player.reset_variables.connect(_set_player_variables)
	
	player.current_state = player.States.GROUND
	player.main_vars.other_vars.ability_overide = true
	player.main_vars.other_vars.can_switch = false
	player.reset_abilities.emit()
	
	_set_player_variables()

func _player_exited(body : Player):
	if body == player:
		active = false
		player._reset_main_vars()
		queue_free()

func _set_player_variables():
	if active == false:
		return
	
	
	var to_change : Dictionary = data.get(1)
	for dict : Dictionary in player.main_vars.values():
		for variable_name in dict.keys():
			for changing_variables in data.get(1).keys():
				if variable_name == changing_variables:
					player_stats.set(variable_name, dict.get(variable_name))
					dict.set(variable_name, to_change.get(variable_name))
