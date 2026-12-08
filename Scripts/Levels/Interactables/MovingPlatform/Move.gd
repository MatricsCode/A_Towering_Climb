extends Effect

enum States {MOVING_PLAYER, MOVING_BACK}

var path : Path2D
var path_follower : PathFollow2D

var current_state := 0

var player : Player

func _effect_ready():
	path_follower = interactable.target

func _player_entered(entered_player : Player):
	player.current_state = player.States.OVERIDDEN
	player.main_vars.other_vars.ability_overide = true
	player.reset_abilities.emit()
	player = entered_player

func _moving_player():
	path_follower.progress += interactable.speed
	player.position = path_follower.position
	interactable.position = path_follower.position
func _moving_back():
	path_follower.progress_ratio -= interactable.speed
	interactable.position = path_follower.position

func _physics_process(delta):
	if current_state == States.MOVING_PLAYER:
		_moving_player()
	elif current_state == States.MOVING_BACK:
		_moving_back()
