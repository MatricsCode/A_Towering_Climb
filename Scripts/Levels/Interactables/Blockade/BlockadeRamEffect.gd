extends Effect

var min_speed := 5000

func _player_entered(player : Player):
	if player.current_state == player.States.ABILITY:
		if player.velocity.x > -min_speed && player.velocity.x < min_speed:
			return 
		
		interactable.set_collision_layer_value(3, false)
		
		var anim = str("broken_%s" % interactable.wall_type.to_lower())
		nodes.get("sprite").play(anim)
