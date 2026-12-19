extends Node

@export var cam : Camera2D

var shake_count := 0.0
var shake_variables := {"player" : 0, "intensity" : 0.0, "duration" : 0.0, "direction" : Vector2.ZERO, "recession" : 0.0}
var stop_shaking := false
var is_shaking := false
var timer = 0

func _ready():
	Signals.shake_screen.connect(_shake_main)

func _process(delta):
	if is_shaking:
		_shake_calc()

func _shake_main(player : int, intensity : float, duration : float, direction : Vector2, recession : float):
	shake_variables["player"] = player
	shake_variables["intensity"] = intensity *15
	shake_variables["duration"] = duration
	shake_variables["direction"] = direction
	shake_variables["recession"] = recession
	
	shake_count = 0
	is_shaking = true

func _shake_action():
	var intensity = shake_variables.get("intensity")
	var direction = shake_variables.get("direction")
	var offset = Vector2(randf_range(intensity*-1,intensity),randf_range(intensity*-1,intensity))
	offset = offset + direction * 2
	cam.offset = offset

func _shake_calc():
	shake_count += 0.01
	_shake_action()
	
	if shake_count >= shake_variables.get("duration") and !stop_shaking:
		shake_count = 0
		stop_shaking = true
	elif shake_count < shake_variables.get("recession") && stop_shaking:
		shake_variables["intensity"] *= 0.8
	elif shake_count >= shake_variables.get("recession") and stop_shaking:
		cam.offset = Vector2.ZERO
		stop_shaking = false
		is_shaking = false
