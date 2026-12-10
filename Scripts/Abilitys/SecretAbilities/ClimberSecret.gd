extends SecretAbility

var adjustments : Dictionary = {"speed" : 150, "climbing_speed" : 100}

func _ready():
	for dict : Dictionary in player.main_vars.values():
		for attribute in adjustments.keys():
			if dict.has(attribute):
				var temp = dict[attribute]
				dict[attribute] = temp + adjustments.get(attribute)
	
	player._configure_resets()
	
	abilities_required = [preload("uid://d1orsl3fcwm7b"), preload("uid://cponxnrjprbnu")]
	_check_combinations()
	await get_tree().create_timer(0.1).timeout
	
	if active:
		pass
