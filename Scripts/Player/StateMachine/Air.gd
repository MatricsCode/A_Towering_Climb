extends Node

signal switch(new_state, additional)

@export var player : Player
@export var sprite : AnimatedSprite2D
@export var detectors : Node2D

@export var wait_time : float
var clock := Timer

var fall_speed := 25.0
var coyote_timer : Timer

var current := false

var can_control := true

func _ready():
	await player.start
	
	detectors.on_ground.connect(func(is_true : bool):
		if !current or !is_true:
			return
		
		switch.emit(player.States.GROUND, "Land", fall_speed)
		fall_speed = 25
		can_control = true
		player.main_vars.other_vars.ability_overide = false)
	detectors.on_edge.connect(func(is_true : bool):
		if !current or !is_true or Input.is_action_pressed(player.inputs.Down):
			return
		var count = 0
		while !detectors.is_on_edge and count < 10:
			await get_tree().create_timer(0.05).timeout
			count += 1
		
		
		switch.emit(player.States.CLIMB, "WallHit", fall_speed)
		fall_speed = 25
		can_control = true
		player.main_vars.other_vars.ability_overide = false)
	#detectors.on_roof.connect(func(is_true : bool):
		#if !current or !is_true:
			#return
		#can_control = false
		#fall_speed = -25
		#player.main_vars.other_vars.ability_overide = true)
	detectors.on_roof.connect(func(is_true : bool):
		if !is_true:
			return
		player.velocity.y = 0)
	
	coyote_timer = Timer.new()
	
	add_child(coyote_timer)
	coyote_timer.wait_time = wait_time
	coyote_timer.one_shot = true

func _physics_process(_delta):
	if player.current_state != player.States.AIR:
		current = false
		return
	elif player.current_state == player.States.AIR:
		current = true
	
	#if detectors.is_on_ground:
		#switch.emit(player.States.GROUND, "Land", fall_speed)
		#fall_speed = 25
		#can_control = true
		#player.main_vars.other_vars.ability_overide = false
	
	if Input.is_action_pressed(player.inputs.Jump) and !coyote_timer.is_stopped():
		coyote_timer.stop()
		_jump()
	
	if Input.is_action_just_released(player.inputs.Down) and detectors.is_on_edge:
		
		switch.emit(player.States.CLIMB, "WallHit", fall_speed)
		fall_speed = 25
		can_control = true
		player.main_vars.other_vars.ability_overide = false
	
	_variable_jump()
	_air()

func _air():
	var drop = func drop():
		if fall_speed < player.TERMINAL_VELOCITY: # Checks and adjusts the current gravity
			fall_speed += player.main_vars.air_vars.gravity
			player.main_vars.air_vars.gravity += player.main_vars.air_vars.gravity_increase
		
		if Input.is_action_pressed(player.inputs.Down):
			fall_speed += player.main_vars.air_vars.gravity
		
		if fall_speed > -150 and fall_speed < 0:
			fall_speed = 100
		
		player.velocity.y = fall_speed
	
	if can_control:
		player.main_vars.other_vars.ability_overide = false
		_air_movement()
	else:
		player.velocity.x = lerpf(player.velocity.x, 0.0, 0.05)
	drop.call()
	_turn()

func _coyote_time():
	coyote_timer.start()
func _variable_jump():
	if Input.is_action_just_released(player.inputs.Jump):
		player.main_vars.air_vars.gravity_increase += 10

func _jump(climbing : bool = false):
	fall_speed = -player.main_vars.air_vars.jump_strength
	player._reset_main_vars(1)
	
	if climbing:
		player.velocity.x = -player.main_vars.ground_vars.speed * player._get_sprite_rotation()
		player.position.x -= 10 * player._get_sprite_rotation()
		#player.main_vars.air_vars.gravity = 100
func _turn():
	if player.velocity.x > 0:
		sprite.flip_h = false
	elif player.velocity.x < 0:
		sprite.flip_h = true

func _input_delay(time : float):
	can_control = false
	await get_tree().create_timer(time).timeout
	can_control = true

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
		player.velocity.x += 50 * direction
	elif direction != movement_direction:
		player.velocity.x += 25 * direction
	
	player.velocity.x = clamp(player.velocity.x, -player.main_vars.ground_vars.speed, player.main_vars.ground_vars.speed)
