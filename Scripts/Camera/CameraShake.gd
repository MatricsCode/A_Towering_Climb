extends Node

@export var camera_controller : Node2D
@export var cam : Camera2D
@export var shake_timer : Timer

var shake_variables := {"player" : 0, "intensity" : 0.0, "duration" : 0.0, "direction" : Vector2.ZERO, "recession" : 0.0}
var stop_shaking := false
var is_shaking := false

func _ready():
	Signals.shake_screen.connect(_shake_main)
	shake_timer.timeout.connect(_shake_timeout)

func _process(_delta):
	if camera_controller.animation_playing:
		return
	
	if is_shaking:
		_shake_action()
		
		if stop_shaking:
			shake_variables.set("intensity", shake_variables.get("intensity")*0.8)

func _shake_main(player : int, intensity : float, duration : float, direction : Vector2, recession : float):
	if player == camera_controller.player_number:
		shake_variables["player"] = player
		shake_variables["intensity"] = intensity *15
		shake_variables["duration"] = duration
		shake_variables["direction"] = direction
		shake_variables["recession"] = recession
		
		shake_timer.wait_time = duration
		shake_timer.start()
		is_shaking = true

func _shake_action():
	var intensity = shake_variables.get("intensity")
	var direction = shake_variables.get("direction")
	var offset = Vector2(randf_range(intensity*-1,intensity),randf_range(intensity*-1,intensity))
	offset = offset + direction * 2
	cam.offset = offset

func _shake_timeout():
	if !stop_shaking:
		stop_shaking = true
		shake_timer.wait_time = shake_variables.get("recession")
	else:
		cam.offset = Vector2.ZERO
		stop_shaking = false
		is_shaking = false
