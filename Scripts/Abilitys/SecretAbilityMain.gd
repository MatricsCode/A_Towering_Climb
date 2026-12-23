extends Ability
class_name SecretAbility

var combinations_of_abilities : Dictionary[int, Array]
var abilities : Array[Node]
var particle_positions : Dictionary[String, Vector2] = {"Walking" : Vector2.ZERO,
	"Jumping" : Vector2.ZERO, "Climbing" : Vector2.ZERO}

func _check_combinations():
	for itteration in combinations_of_abilities.size():
		var matching_abilities : int = 0
		
		for equiped_abilities in get_parent().get_children():
			if combinations_of_abilities.get(itteration).has(equiped_abilities.get_script()):
				matching_abilities += 1
		
		if matching_abilities >= combinations_of_abilities.get(itteration).size():
			_activate_ability(itteration)

@warning_ignore("unused_parameter") func _activate_ability(number : int) -> void:
	pass
