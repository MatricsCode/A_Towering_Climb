extends Effect

const SCRIPT : Script = preload("uid://clix5xqay4du2")


var reset_vars : Array

func _player_entered(player : Player):
	if !active:
		return
	
	player.start_ability.emit(SCRIPT, [])
	
	nodes.get("collected").emitting = true
