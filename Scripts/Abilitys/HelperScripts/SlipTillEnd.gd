extends HelperScript

func _helper_ready():
	player.main_vars.other_vars.can_switch = false
	player.main_vars.other_vars.ability_overide = true
	
	player.reset_abilities.emit()
	player.current_state = player.States.OVERIDDEN
	
	player.velocity.y = 0
	player.velocity.x = player._get_sprite_rotation() * data.get(0)
	
	nodes.get("sprite").play("land")
	nodes.get("detector").half_on_ground.connect(_on_ground)
	nodes.get("detector").on_ground.connect(_air_check)
	nodes.get("detector").on_wall.connect(_on_wall)
	
	if data.size() == 3:
		data.set(3, player._get_sprite_rotation())

func _physics_process(_delta):
	player.velocity.x -= data.get(1) * data.get(3)
	
	if player.velocity.x > -50 and player.velocity.x < 50:
		_switch_back()

func _on_ground(is_true : bool):
	if !is_true:
		return
	player.position.x -= 25 * player._get_sprite_rotation() * 0.05
	_switch_back()
func _air_check(is_true : bool):
	if is_true:
		return
	
	player.current_state = player.States.AIR
	player.main_vars.other_vars.can_switch = true
	player.main_vars.other_vars.ability_overide = false
	queue_free()
func _on_wall(is_true : bool):
	if !is_true:
		pass
	
	_switch_back()
func _switch_back():
	await get_tree().create_timer(data.get(2)).timeout
	
	player.current_state = player.States.GROUND
	player.main_vars.other_vars.can_switch = true
	player.main_vars.other_vars.ability_overide = false
	queue_free()
