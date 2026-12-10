extends Effect

func _player_entered(player : Player):
	if player.current_state == player.States.ABILITY:
		if interactable.wall_type == "Glass" or interactable.wall_type == "Tape":
			interactable.set_collision_layer_value(3, false)
			
			var anim = str("broken_%s" % interactable.wall_type.to_lower())
			nodes.get("sprite").play(anim)
