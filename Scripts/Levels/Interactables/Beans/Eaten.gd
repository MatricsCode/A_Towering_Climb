extends Effect

const SCRIPT : Script = preload("uid://clix5xqay4du2")

var reset_vars : Array

func _player_entered(player : Player):
	player.start_ability.emit(SCRIPT, [])
