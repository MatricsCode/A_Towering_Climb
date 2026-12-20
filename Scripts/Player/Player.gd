extends CharacterBody2D
class_name Player

signal start()
signal switched(new_state : int)
@warning_ignore("unused_signal") signal start_ability(ability : Script, data : Array)
signal update_source()
@warning_ignore("unused_signal") signal reset_abilities()
signal reset_variables()
@warning_ignore("unused_signal") signal add_helper(helper_script : HelperScript, data : Array)
signal change_main_vars()

@export var player_source : PlayerSource

@export_group("Nodes")
@export var sprite : AnimatedSprite2D
@export var detectors : Node2D
@export var animations : Node
@export var sound_effects : AudioStreamPlayer
@export var particle_effects : Node2D
@export_subgroup("UI tags")
@export var steam_name : Label
@export var status_image : TextureRect
@export var secondary_text : RichTextLabel
@export_group("States")
@export var ground : Node
@export var air : Node
@export var climb : Node
@export var pause : Node

## --- Enums ---
enum States {GROUND, AIR, CLIMB, PAUSED, ABILITY, OVERIDDEN, SWITCHING, EMPTY}

## --- Constants ---

const TERMINAL_VELOCITY := 4800

## --- Variables ---
var current_state
var ID

## To see all of the different values, go to "SecretAbilityMain"
var main_vars : Dictionary = {
	"ground_vars" : {"speed" : 600},
	"air_vars" : {"jump_strength" : 1250, "jump_increase" : 1, 
		"gravity" : 0, "gravity_increase" : 2},
	"climbing_vars" : {"climbing_speed" : 300},
	"other_vars" : {"can_switch" : true, "ability_overide" : false, "camera_follow" : true, 
		"status_bar" : false},}
var main_vars_reset = []

var inputs = {}

var test_state := 0

var overide_speed = 0
var overide_count = 0

## ---- Functions ----
func _ready(): ## Runns as soon as the player is loaded into the scenes
	GlobalScript.player_positions.set(self, position)
	
	current_state = States.OVERIDDEN
	
	_configure_resets()
	
	position.y -= 25
	Signals.start_anim_finished.connect(func():
		_status_effect_update(true, null)
		_status_effect_update(false, "")
		current_state = States.PAUSED
		position = Vector2(0,-50))
	Signals.start_camera_zoom_finished.connect(func():
		current_state = States.GROUND)
	Signals.lobby_finished_game.connect(func(_winner : Player):
		current_state = States.PAUSED
		velocity = Vector2.ZERO
		animations.overide = true
		
		set_collision_layer_value(1, false)
		
		await Signals.vignette
		await get_tree().create_timer(1.0).timeout
		position = Vector2(0,-50)
		current_state = States.PAUSED
		
		animations.overide = false
		set_collision_layer_value(1, true))
	Signals.paused.connect(func(is_paused : bool): 
		if is_paused: 
			current_state = States.PAUSED
		else:
			if detectors.is_on_wall:
				current_state = States.CLIMB
			elif !detectors.is_on_wall and detectors.is_on_ground:
				current_state = States.GROUND
			else:
				current_state = States.AIR)
	
	ground.switch.connect(_switch_ground)
	air.switch.connect(_switch_air)
	climb.switch.connect(_switch_climb)
	pause.switch.connect(_switch_pause)
	update_source.connect(func():
		steam_name.text = player_source.player_name
		sprite.sprite_frames = player_source.sprite_frame
		sprite.play("idle"))
	
	await _configure_inputs()
	
	if Steam.getSteamID() == player_source.steam_ID:
		current_state = States.AIR
		start.emit()
		update_source.emit()
	else:
		current_state = States.EMPTY

func _physics_process(_delta):  ## Runs every physics frames
	if overide_speed != 0 and overide_count < 10:
		velocity.x = overide_speed * _get_sprite_rotation()
		overide_count += 1
	elif overide_speed != 0 && overide_count >= 10:
		overide_speed = 0
		overide_count = 0
	
	GlobalScript.player_positions.set(self, position)
	move_and_slide()

## -- Switch Functions --
func _switch_ground(new_state : States, additional := ""):
	if !main_vars.get("other_vars").get("can_switch"):
		return
	
	if new_state == States.AIR:
		if additional == "Jump":
			air._jump()
		elif additional == "Fall":
			air._coyote_time()
		
	elif new_state == States.CLIMB:
		position.y -= 25
	
	switched.emit(new_state)
	current_state = new_state
func _switch_air(new_state : States, additional := "",  fall_speed := 0.0):
	if !main_vars.get("other_vars").get("can_switch"):
		return
	
	var emit = true
	
	if additional == "WallHit":
		climb._slide(fall_speed)
	elif additional == "Land":
		switched.emit(new_state)
		emit = false
		current_state = States.OVERIDDEN
		var crouch_time = fall_speed / 12800
		animations.overide = true
		sprite.play("land")
		
		var number = player_source.player_number
		if crouch_time > 0.3:
			Signals.shake_screen.emit(number,crouch_time,crouch_time, Vector2.DOWN, crouch_time/2)
		
		velocity = Vector2.ZERO
		current_state = States.OVERIDDEN
		
		await get_tree().create_timer(crouch_time).timeout
		animations.overide = false
	
	_reset_main_vars()
	if emit: switched.emit(new_state)
	current_state = new_state
func _switch_climb(new_state : States, additional := ""):
	if !main_vars.get("other_vars").get("can_switch"):
		return
	
	if new_state == States.GROUND:
		if additional == "Finished":
			position.x += 25 * _get_sprite_rotation() * -1
			_switch_timeout(0.1)
		elif additional == "OnEdge":
			main_vars.other_vars.can_switch = false
			position.y -= 75.0
			position.x += 100 * _get_sprite_rotation()
			velocity = Vector2.DOWN
			current_state = States.OVERIDDEN
			
			var crouch_time = 0.2
			animations.overide = true
			sprite.play("land")
			
			await get_tree().create_timer(crouch_time).timeout
			animations.overide = false
			
			main_vars.other_vars.can_switch = true
			_reset_main_vars()
		
	elif new_state == States.AIR:
		if additional == "Jump":
			air._jump(true)
	
	switched.emit(new_state)
	current_state = new_state
func _switch_pause(new_state : States, additional := ""):
	switched.emit(new_state)
	current_state = new_state
	if additional == "":
		pass
	else:
		pass
func _switch_ability(new_state : States, additional := ""):
	if additional == "Glide" and new_state == States.GROUND:
		animations.overide = true
		sprite.play("land")
		
		velocity = Vector2.ZERO
		current_state = States.OVERIDDEN
		
		await get_tree().create_timer(500.0/19200.0).timeout
		animations.overide = false
		
		_reset_main_vars()
	elif additional == "Glide" and new_state == States.CLIMB:
		pass
	
	switched.emit(new_state)
	current_state = new_state
	
	if additional.contains("Raming Jump") and new_state == States.AIR:
		overide_speed = int(additional.split("p").get(1))
		position.y -= 10
		air._jump()

func _switch_timeout(time : float):
	main_vars.other_vars.can_switch = false
	await get_tree().create_timer(time).timeout
	main_vars.other_vars.can_switch = true

func _reset_main_vars(key : int = -1): ## 0 = Ground, 1 = Air, 2 = Climb
	var keys = main_vars.keys()
	var current_key = keys[key]
	
	var current_item = 0
	
	for i in main_vars:
		
		for y in main_vars.get(i).size():
			
			if key != -1 and  current_key == i:
				var temp = main_vars_reset.get(current_item)
				var keys_2 = main_vars.get(i).keys()
				
				main_vars.get(i).set(keys_2[y], temp)
			
			else:
				var temp = main_vars_reset.get(current_item)
				var keys_2 = main_vars.get(i).keys()
				
				main_vars.get(i).set(keys_2[y], temp)
			
			
			current_item += 1
	
	reset_variables.emit()
func _change_main_vars(variable : String, new_value : Variant):
	var count := 0
	var found := false
	
	for dict : Dictionary in main_vars:
		if found:
			return
		
		for key : String in dict.keys():
			count += 1
			if key == variable:
				dict.set(key, new_value)
				found = true
				return
	
	main_vars_reset[count] = new_value
	
	
	change_main_vars.emit()

func _play_sound(sound : Resource):
	sound_effects.pitch_scale = randf_range(0.8, 1.2)
	sound_effects.stream = sound
	sound_effects.play()
func _get_sprite_rotation():
	if sprite.flip_h == false:
		return 1
	else:
		return -1

func _configure_inputs():
	var all_inputs = InputMap.get_actions()
	var search_for = str("P", player_source.player_number, "_")
	
	var current_inputs = []
	
	for input in all_inputs:
		if input.contains(search_for):
			current_inputs.append(input)
	
	for input in current_inputs:
		var current_input = input.split("_")
		inputs[current_input[1]] = input
	
	if player_source.steam_ID != Steam.getSteamID():
		for i in inputs.keys():
			inputs.set(i, "")
	
	return true
func _configure_resets():
	main_vars_reset.clear()
	for i in main_vars:
		for y in main_vars[i]:
			main_vars_reset.append(main_vars.get(i).get(y))

func _status_effect_update(change_image : bool, data = null):
	if change_image:
		if data != null:
			status_image.visible = true
		else:
			status_image.visible = false
			return
		status_image.texture = data
	else:
		if data != "":
			secondary_text.visible = true
		else:
			secondary_text.visible = false
			return
		secondary_text.text = data














#func _status_bar_activate(max_value : float = 10.0, min_value : float = 0.0, time : float = -1, increments : float = 0.1, direction : int = 0):
	#status_bar.modulate.a = 0
	#
	#status_bar.max_value = max_value
	#status_bar.min_value = min_value
	#
	#status_bar.set_fill_mode(direction)
	#
	#if time != -1:
		#increments = max_value / time
	#
	#var timer = Timer.new()
	#timer.autostart = false
	#timer.timeout.connect(func():
		#if status_bar.value <= max_value:
			#status_bar.value += increments
		#else:
			#timer.queue_free()
			#status_bar.modulate.a = 0)
	#
	#add_child(timer)
#func _status_bar_deactivate():
	#pass
