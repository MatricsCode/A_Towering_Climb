extends Ability

var min_gliding_speed = 500

func _ability_ready():
	activation_state = player.States.AIR
	
	detectors.on_ground.connect(func(is_true : bool):
		if !is_true or !active:
			return
		active = false
		_switch_to_state(false, player.States.GROUND, "Glide"))
	detectors.on_wall.connect(func(is_true : bool):
		if !is_true or !active:
			return
		active = false
		_switch_to_state(false, player.States.CLIMB, "Glide"))

func _physics_process(_delta):
	if (player.current_state != activation_state and player.current_state != player.States.ABILITY):
		current_state = false
		active = false
		return
	elif player.current_state == activation_state or player.current_state == player.States.ABILITY:
		current_state = true
	
	elif player.main_vars.other_vars.ability_overide and did_switch:
		_switch_to_state(false, player.States.AIR, "Glide")
		_reset_ability()
		return
	
	if player.velocity.y < min_gliding_speed / increased_power:
		return
	
	if !active and Input.is_action_pressed(player.inputs.Jump):
		particle_effects.stop.emit("Jumping", [])
		player._reset_main_vars()
		_switch_to_state()
	
	if Input.is_action_just_released(player.inputs.Jump):
		player.air.fall_speed = 500
		player.main_vars.air_vars.gravity = 500.0
		player.main_vars.air_vars.gravity_increase = 5.0
		_switch_to_state(false, player.States.AIR, "Glide")
	
	if active:
		_glide()
	
	
	#if Input.is_action_just_pressed("Jump") and player.velocity.y > min_gliding_speed and !current:
		#_overide(true)
		#var tweener = get_tree().create_tween()
		#var time = player.air_state.fall_speed / 9600
		#tweener.tween_property(player, "velocity.y", min_gliding_speed, time)
	#elif Input.is_action_just_released("Jump"):
		#_overide(false)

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
	pass

func _reset_ability():
	sprite.play("Fall")
	player.current_state = player.States.AIR
	player.velocity.x = 0
