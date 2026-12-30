extends Ability

var min_gliding_speed = 500

var reset_ability := false

func _ability_ready():
	activation_state = player.States.AIR
	
	detectors.on_ground.connect(func(is_true : bool):
		if is_true && reset_ability:
			reset_ability = false
			return
		
		if !is_true or !active:
			return
		active = false
		particle_effects.ability_start.emit("Landing", "Gliding")
		_switch_to_state(false, player.States.GROUND, "Glide"))
	detectors.on_wall.connect(func(is_true : bool):
		if !is_true or !active:
			return
		active = false
		particle_effects.ability_start.emit("Jumping", "Gliding")
		_switch_to_state(false, player.States.CLIMB, "Glide"))

func _physics_process(_delta):
	if (player.current_state != activation_state && player.current_state != player.States.ABILITY
		or player.main_vars.other_vars.ability_overide or reset_ability):
		current_state = false
		_reset_vars()
		return
	
	elif player.current_state == activation_state or player.current_state == player.States.ABILITY:
		current_state = true
	
	if player.current_state == player.States.ABILITY && !did_switch:
		return
	
	if Input.is_action_pressed(player.inputs.Jump) && !active && player.velocity.y > min_gliding_speed * increased_power:
		particle_effects.ability_stop.emit("Jumping", "Gliding", [])
		_switch_to_state()
	elif Input.is_action_just_released(player.inputs.Jump) && active:
		_switch_to_state(false, player.States.AIR, "Glide")
	
	if active:
		_glide()

func _glide():
	_air_movement()
	sprite.play("glide")
	player.velocity.y = min_gliding_speed / increased_power
	
	turn()

func _air_movement():
	var direction = Input.get_axis(player.inputs.Left, player.inputs.Right)
	var movement_direction : int
	
	if player.velocity.x < 0:
		movement_direction = -1
	elif player.velocity.x > 0:
		movement_direction = 1
	else:
		movement_direction = 0
	
	if direction == 0:
		if player.velocity.x > -50 and player.velocity.x < 50:
			player.velocity.x = 0
		else:
			player.velocity.x -= 25 * movement_direction
	elif direction == movement_direction:
		player.velocity.x += 50 * direction * increased_power
	elif direction != movement_direction:
		player.velocity.x += 25 * direction * increased_power
	
	player.velocity.x = clamp(player.velocity.x, -player.main_vars.ground_vars.speed, player.main_vars.ground_vars.speed)
func turn():
	if player.velocity.x > 0:
		sprite.flip_h = false
	elif player.velocity.x < 0:
		sprite.flip_h = true

func _reset_vars():
	current_state = false
	active = false
	did_switch = false
func _reset_ability():
	if active:
		_switch_to_state(false, player.States.AIR, "Glide")
		reset_ability = true
