extends Ability

const STAT_CHANGER = preload("uid://cqisc4w6kowuw")

func _signal_ability(_ability : Script, _data : Array = []):
	
	var count = 0
	var multiplier = 0.9
	while count < increased_power:
		multiplier += 0.1
		count += 1
	
	
	player.add_helper.emit(STAT_CHANGER, true, [5, {"speed" = 250 * multiplier, "climbing speed" = 150 * multiplier}])

#var reset_vars = []
#var timer : Timer
#
#var count = 0
#
#func _ability_ready():
	#timer = Timer.new()
	#timer.wait_time = 5
	#add_child(timer)
	#
	#reset_vars.assign(player.main_vars_reset)
	#
	#timer.timeout.connect(_timer_timeout)
	#player.change_main_vars.connect(func(): 
		#reset_vars.clear()
		#reset_vars.assign(player.main_vars_reset))
	#player.reset_variables.connect(func():
		#if count != 0:
			#player.main_vars.get("ground_vars")["speed"] *= (1.1 * count)
			#player.main_vars.get("air_vars")["jump_strength"] *= (1.1 * count)
			#player.main_vars.get("climbing_vars")["climbing_speed"] *= (1.1 * count))
#
#func _signal_ability(_ability : Script, _data : Array = []):
	#timer.stop()
	#timer.start()
	#
	#count += 1
	#
	#player.main_vars.get("ground_vars")["speed"] *= 1.1
	#player.main_vars.get("air_vars")["jump_strength"] *= 1.1
	#player.main_vars.get("climbing_vars")["climbing_speed"] *= 1.1
	#
	#player._status_effect_update(true, preload("uid://cwwdbeturt22m"))
#
#func _timer_timeout():
	#count = 0
	#player.main_vars_reset.assign(reset_vars)
	#player._reset_main_vars()
	#
	#player._status_effect_update(true)
