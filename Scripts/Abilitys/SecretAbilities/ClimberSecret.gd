extends SecretAbility

func _ready():
	combinations_of_abilities.set(0, [preload("uid://64rhdyokmrk"), preload("uid://cponxnrjprbnu")])
	combinations_of_abilities.set(1, [preload("uid://clix5xqay4du2")])
	
	_check_combinations()


func _activate_ability(number : int) -> void:
	abilities = get_parent().get_children()
	
	if number == 0:
		_the_classic()
	elif number == 1:
		_the_beans()

func _the_classic():
	for i in abilities:
		if i.name == "Ram":
			i.MAX_SPEED = 6000.0
		elif i.name == "Glide":
			i.min_gliding_speed = 750.0

func _the_beans():
	pass
