extends SecretAbility

func _ready():
	combinations_of_abilities.set(0, [preload("uid://b0imh5jcjfvpr"), preload("uid://cponxnrjprbnu")])
	combinations_of_abilities.set(1, [preload("uid://clix5xqay4du2")])
	
	_check_combinations()
	

func _activate_ability(number : int) -> void:
	if number == 0:
		_the_classic()
	elif number == 1:
		_the_beans()

func _the_classic():
	print("You have chosen the classic combo of gliding and raming :D\ngood choice!")

func _the_beans():
	pass
