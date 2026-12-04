extends Effect

var path : Path2D
var path_follower : PathFollow2D

func _effect_ready():
	path = interactable.path
	path_follower = interactable.path_follower

func _player_entered(player : Player):
	player.current_state = player.States.OVERIDDEN
	player.main_vars.other_vars.ability_overide = true
	player.reset_abilities.emit()
	_move(player)

func _move(player : Player):
	pass
