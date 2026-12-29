extends Effect

enum States {MOVING_PLAYER, MOVING_BACK, WAITING}

var path_follower : PathFollow2D

var current_state := States.WAITING

var players : Array[Player]

func _effect_ready():
	await get_tree().create_timer(0.1).timeout
	path_follower = interactable.target

func _trigger(entered_player : Player):
	active = true
	players.append(entered_player)
	
	current_state = States.MOVING_PLAYER
	
	for player in players:
		player.current_state = player.States.OVERIDDEN
		player.main_vars.other_vars.ability_overide = true
		player.reset_abilities.emit()
		player = entered_player
		player.z_index = 6
func _player_exited(exited_player : Player):
	players.erase(exited_player)
	exited_player.z_index = 3

func _moving_player():
	path_follower.progress += interactable.speed
	interactable.position = path_follower.position
	
	for player in players:
		player.current_state = player.States.OVERIDDEN
		player.position = path_follower.position
		player.sprite.play("idle")
	
	if path_follower.progress_ratio == 1:
		current_state = States.MOVING_BACK
		for player in players:
			player.current_state = player.States.AIR
			player.z_index = 3
		players.clear()
func _moving_back():
	path_follower.progress -= interactable.speed
	interactable.position = path_follower.position
	
	if path_follower.progress_ratio == 0:
		process_mode = PROCESS_MODE_DISABLED
		current_state = States.WAITING
		active = false

func _physics_process(_delta):
	if !active:
		set_process_mode(PROCESS_MODE_DISABLED)
	
	if current_state == States.MOVING_PLAYER:
		_moving_player()
	elif current_state == States.MOVING_BACK:
		_moving_back()
