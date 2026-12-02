extends HelperScript

func _helper_ready():
	player.main_vars.other_vars.can_switch = false
	player.main_vars.other_vars.ability_overide = true
	
	player.reset_abilities.emit()
	player.current_state = player.States.OVERIDDEN
	
	player.velocity.x = player._get_sprite_rotation() * data.get(0)
	
	nodes.get("sprite").play("land")
	nodes.get("detector").half_on_ground.connect(_on_ground)
	nodes.get("detector").on_wall.connect(_on_wall)

func _on_ground(is_true : bool):
	if !is_true:
		return
	
	player.current_state = player.States.GROUND
	player.main_vars.other_vars.can_switch = true
	player.main_vars.other_vars.ability_overide = false
	queue_free()
func _on_wall(is_true : bool):
	if !is_true:
		pass
	
	player.position.x -= 5 * player._get_sprite_rotation()
	player.current_state = player.States.GROUND
	player._switch_timeout(0.05)
	player.main_vars.other_vars.ability_overide = false
	queue_free()
