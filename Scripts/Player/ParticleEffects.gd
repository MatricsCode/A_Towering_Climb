extends Node2D

@export var player : Player
@export var states : Dictionary = {"Ground" : null, "Air" : null, "Climbing" : null, "Paused" : null}

signal ability_start(emitter : String, ability : String, data : Array)
signal ability_stop(emitter : String, ability : String, data : Array)

var emitters = {}

var current_state : int = 0

func _ready():
	Signals.lobby_start_game.connect(func():
		for i in emitters.values(): 
			i.emitting = false)
	
	for i in get_children():
		emitters[i.name] = i
	
	ability_start.connect(_start_emitting)
	ability_stop.connect(_stop_emitting)
	
	player.switched.connect(_switch_effects)

func _ground_effects():
	if player.velocity.x > -50 && player.velocity.x < 50:
		emitters.get("Walking").emitting = false
	else:
		emitters.get("Walking").emitting = true
	
	if player.velocity.x > player.main_vars.ground_vars.speed * player._get_sprite_rotation():
		emitters.get("Walking").speed_scale = 2
	else:
		emitters.get("Walking").speed_scale = 1
	
	var process_material : ParticleProcessMaterial = emitters.get("Walking").process_material
	process_material.direction = Vector3(100 * player._get_sprite_rotation(), -50, 0)
func _air_effects():
	pass
func _climbing_effects():
	pass
func _paused_effects():
	pass
func _overidden_effects():
	for i in emitters.values():
		i.emitting = false

func _switch_effects(new_state : int):
	for i in emitters.values():
		i.emitting = false
	
	if current_state == player.States.AIR and new_state == player.States.GROUND:
		emitters.get("Landing").emitting = true
	elif current_state == player.States.GROUND and new_state == player.States.AIR and Input.is_action_pressed(player.inputs.get("Jump")):
		emitters.get("Landing").emitting = true
	
	
	if new_state == player.States.GROUND:
		emitters.get("Walking").amount = 8
	
	
	elif new_state == player.States.OVERIDDEN:
		for i in emitters.values():
			i.emitting = false
	elif new_state == player.States.ABILITY:
		for i in emitters.values():
			i.emitting = false
	
	current_state = new_state

func _physics_process(_delta):
	if current_state == player.States.GROUND:
		_ground_effects()
	elif current_state == player.States.AIR:
		_air_effects()
	elif current_state == player.States.CLIMB:
		_climbing_effects()
	
	if player.current_state == player.States.OVERIDDEN:
		_overidden_effects()

func _start_emitting(emitter : String, ability : String, data : Array = []):
	emitters.get(emitter).emitting = true
	
	if ability == "Ram":
		if emitter == "Walking":
			emitters.get("Walking").emitting = true
			
			_rotate_emitter("Walking")
			
		
		elif emitter == "Climbing":
			emitters.get("Walking").emitting = false
			
			emitters.get("Climbing").emitting = true
			emitters.get("Climbing").speed_scale = 3
	if ability == "Sandwich Throw":
		emitters.get(emitter).texture = data[0]
	if ability == "MultiJump": pass
func _stop_emitting(emitter : String, _ability : String, _data : Array = []):
	emitters.get(emitter).emitting = false
	emitters.get(emitter).speed_scale = 1.0

func _rotate_emitter(emitter : String):
	var process_material : ParticleProcessMaterial = emitters.get(emitter).process_material
	process_material.direction = Vector3(100 * player._get_sprite_rotation(), -50, 0)
	emitters.get(emitter).process_material = process_material
