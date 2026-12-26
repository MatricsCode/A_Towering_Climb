extends Ability

var MAX_SPEED := 4000.0

var ram_speed := 0.0
var ramming_addition := -100.0
var flying := false
var fall_speed := 25.0
var fall_gravity := 10.0
var fall_increase := 25.0

var timer : Timer
var can_ram := true

func _ability_ready():
	timer = Timer.new()
	timer.wait_time = 2
	timer.timeout.connect(func(): can_ram = true)
	add_child(timer)

	
	activation_state = player.States.GROUND
	
	detectors.on_ground.connect(func(is_true : bool):
		if !active:
			return
		
		if flying and is_true:
			_switch_to_state(false, player.States.GROUND, "Ram_Fling")
		elif !flying and !is_true:
			player.velocity.x = 50 * player._get_sprite_rotation()
			_switch_to_state(false, player.States.AIR, "Ram")
			particle_effects.ability_stop.emit("Walking", "Ram", []))
	detectors.on_wall.connect(func(is_true : bool):
		if !active or !is_true:
			return
		
		if flying:
			_switch_to_state(false, player.States.AIR, "Ram_Fling")
			particle_effects.ability_start.emit("Climbing", "Ram", [])
			_start_timer()
		elif !flying:
			if ram_speed > 0:
				Signals.shake_screen.emit(player.player_source.player_number, ram_speed/8000.0, ram_speed/16000, Vector2(player._get_sprite_rotation(), 0), ram_speed/8000)
				flying = true
				player.velocity.x = ram_speed * -0.45 * player._get_sprite_rotation()
				fall_speed = ram_speed * -0.6
			else:
				player.main_vars.other_vars["ability_overide"] = true
				_switch_to_state(false, player.States.GROUND, "Ram")
				await get_tree().create_timer(0.1).timeout
				player.main_vars.other_vars["ability_overide"] = false)
	
	player.start_ability.connect(func(ability : Script, data : Array):
		if ability == get_script() && data.get(0) == "Fly":
			Signals.shake_screen.emit(player.player_source.player_number, ram_speed/8000.0, ram_speed/16000, Vector2(player._get_sprite_rotation(), 0), ram_speed/8000)
			flying = true
			player.velocity.x = ram_speed * -0.45 * player._get_sprite_rotation()
			fall_speed = ram_speed * -0.6)

func _physics_process(_delta):
	if (player.current_state != activation_state and player.current_state != player.States.ABILITY 
		or player.main_vars.other_vars.ability_overide):
		current_state = false
		_reset_vars()
		return
	elif player.current_state == activation_state or player.current_state == player.States.ABILITY:
		current_state = true
	
	if !can_ram:
		return
	
	if player.current_state == player.States.ABILITY and !did_switch:
		return
	
	if Input.is_action_just_pressed(player.inputs.Jump) and active and did_switch:
		player.velocity = Vector2(ram_speed * player._get_sprite_rotation() * 2, -100)
		_switch_to_state(false, player.States.AIR, str("Raming Jump%s" % ram_speed))
		particle_effects.ability_stop.emit("Walking", "Ram", [])
		
	
	if Input.is_action_pressed(player.inputs.Ability) and !active and player.main_vars.other_vars.can_switch:
		_switch_to_state()
		particle_effects.ability_start.emit("Walking", "Ram", [])
	
	elif Input.is_action_just_released(player.inputs.Ability) and active and !flying:
		_switch_to_state(false, player.States.GROUND, "Ram")
		particle_effects.ability_stop.emit("Walking", "Ram", [])
	
	if active and !flying:
		_ram()
	elif active and flying:
		_fall()

func _ram():
	ram_speed += ramming_addition
	ramming_addition += 15
	
	ram_speed = clamp(ram_speed, -MAX_SPEED, MAX_SPEED)
	
	player.velocity.x = ram_speed * player._get_sprite_rotation()
	
	sprite.play("ram")
func _fall():
	sprite.play("fall")
	
	if fall_speed < player.TERMINAL_VELOCITY: # Checks and adjusts the current gravity
		fall_speed += fall_gravity
		fall_gravity += fall_increase
	
	player.velocity.y = fall_speed

func _reset_vars():
	ram_speed = 0.0
	ramming_addition = -150.0
	flying = false
	fall_speed = 25.0
	fall_gravity = 10.0
	fall_increase = 25.0
func _reset_ability():
	if detectors.is_on_ground:
		player.velocity = Vector2.ZERO
		_switch_to_state(false, player.States.GROUND, "RamStopped")
	else:
		_switch_to_state(false, player.States.AIR, "RamStopped")

func _start_timer():
	pass
	#timer.start()
	#can_ram = false
