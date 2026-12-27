extends HelperScript

var player_stats

func _helper_ready():
	data.get(0).player_exited.connect(_player_exited)
	var to_change : Dictionary = data.get(1)
	
	player.main_vars.other_vars.can_switch = false
	
	#player.current_state = player.States.GROUND
	#player.main_vars.other_vars.ability_overide = true
	#player.main_vars.other_vars.can_switch = false
	#player.reset_abilities.emit()
	#player_stats[player] = [player.main_vars.ground_vars.speed]
	#player.main_vars.ground_vars.speed = 200 / count
	#player.velocity = Vector2.ZERO
	
	
	
	#for dict : Dictionary in player.main_vars.keys():
		#for variable in dict.values():
			#if to_change.has(variable):
				#player.main_vars

func _player_exited(body : Player):
	if body == player:
		pass
