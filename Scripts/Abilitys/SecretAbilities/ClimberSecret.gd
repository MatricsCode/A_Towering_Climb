extends SecretAbility

#var adjustments : Dictionary = {"speed" : 200, "climbing_speed" : 150}
#var normal_values : Array

#func _ready():
	#await get_tree().create_timer(0.1).timeout
	#
	#for dict : Dictionary in player.main_vars.values():
		#for value in dict.values():
			#normal_values.append(value)
		#
		#for attribute in adjustments.keys():
			#if dict.has(attribute):
				#var temp = dict[attribute]
				#dict[attribute] = temp + adjustments.get(attribute)
	#
	#player._configure_resets()
	#
	#abilities_required = [preload("uid://d1orsl3fcwm7b"), preload("uid://cponxnrjprbnu")]
	#_check_combinations()
	#await get_tree().create_timer(0.1).timeout
	#
	#if active:
		#pass

#func _remove():
	##player.main_vars_reset = normal_values
	##player._reset_main_vars()
	##
	#queue_free()
