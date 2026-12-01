extends Effect

var slip_time := 0.5

func _effect_ready():
	nodes.get("sprite").play("spilled")

func _player_entered(player : Player):
	player.current_state = player.States.OVERIDDEN
	var new_pos := Vector2.ZERO
	
	if player.position.x > interactable.position.x:
		pass
	else:
		pass
	
	var tween = get_tree().create_tween()
	
	
	tween.tween_property(player, "position", new_pos, slip_time)
func _player_exited(player : Player):
	player.stop_slip()
