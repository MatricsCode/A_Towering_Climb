extends SecretAbility

var adjustments : Dictionary[String, Dictionary] = 



func _ready():
	abilities_required = [preload("uid://d1orsl3fcwm7b"), preload("uid://cponxnrjprbnu")]
	_check_combinations()
	await get_tree().create_timer(0.1).timeout
	
	if active:
		pass
