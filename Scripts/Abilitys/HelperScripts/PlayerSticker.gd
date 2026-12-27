extends HelperScript

var player_stats : Array = []

func _helper_ready():
	data.get(0).player_exited.connect(_player_exited)
	var to_change : Dictionary = data.get(1)
	
	player.current_state = player.States.GROUND
	player.main_vars.other_vars.ability_overide = true
	player.main_vars.other_vars.can_switch = false
	player.reset_abilities.emit()
	
	#player_stats[player] = [player.main_vars.ground_vars.speed]
	#player.main_vars.ground_vars.speed = 200
	
	for dict : Dictionary in player.main_vars.values():
		for variable_name in dict.keys():
			for changing_variables in data.get(1).keys():
				prints(variable_name, changing_variables)
				
				if variable_name == changing_variables:
					prints(dict, variable_name, to_change)
					
					print("Working")
					
					
					#player.main_vars

func _player_exited(body : Player):
	if body == player:
		player.reset_variables.emit()
