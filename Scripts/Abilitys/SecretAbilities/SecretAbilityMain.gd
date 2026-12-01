extends Ability
class_name SecretAbility

var abilities_required : Array[Ability] = []
var particle_positions : Dictionary[String, Vector2] = {"Walking" : Vector2.ZERO,
	"Jumping" : Vector2.ZERO, "Climbing" : Vector2.ZERO}

func _check_combinations():
	var combination = 0
	var combin_minimum = 0
	combin_minimum = abilities_required.size()
	
	for equiped_abilities in get_parent().get_children():
		for required_abilities in abilities_required: 
			if equiped_abilities == required_abilities:
				combination += 1
				return
	
	if combination >= combin_minimum:
		active = true
