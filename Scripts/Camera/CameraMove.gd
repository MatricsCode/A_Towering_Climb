extends Node

@export var camera_controller : Node2D


@export var indicator_up : Node2D
@export var indicator_right : Node2D
@export var indicator_left : Node2D
@export var indicator_down : Node2D
@export var indicator_center : Node2D

@export var camera : Camera2D


var is_active := false

var is_next_player := false
var player : Player = null

var overidden := true

func _ready():
	Signals.add_player.connect(func(data : Array):
		if data.get(1) == camera_controller.player_number-1:
			is_next_player = true)
	Signals.player_created.connect(func(new_player : Player):
		await get_tree().create_timer(0.1).timeout
		if is_next_player or is_active == false && overidden == true && player == null:
			player = new_player
			is_active = true
			overidden = false
			is_next_player = false)

func _process(_delta):
	if !is_active:
		return
	
	camera.position = Vector2(randi_range(-10,10), randi_range(-10,10))
	
	_player_controlled()

#func _block_camera(duration):
	#overidden = true
	#await get_tree().create_timer(duration).timeout
	#overidden = false
#func _outside_controlled(input_direction, duration):
	#overidden = true
	#
	#var target_x : float = 0
	#var target_y : float = 0
	#
	#if player.main_vars.other_vars.camera_follow:
		#if input_direction.x == 0:
			#target_x = indicator_center.position.x
		#elif input_direction.x > 0:
			#target_x = indicator_right.position.x
		#elif input_direction.x < 0:
			#target_x = indicator_left.position.x
		#
		#if input_direction.y == 0:
			#target_y = indicator_center.position.y
		#elif input_direction.y > 0:
			#target_y = indicator_down.position.y
		#elif input_direction.y < 0:
			#target_y = indicator_up.position.y
	#else:
		#target_y = indicator_center.position.y
		#target_x = indicator_center.position.x
	#
	#
	#if target_x != cam_x or target_y != cam_y:
		#var cam_movement
		#
		#cam_movement = get_tree().create_tween()
		#cam_movement.set_ease(Tween.EASE_IN_OUT)
		#cam_movement.set_trans(Tween.TRANS_SINE)
		#
		#cam_x = target_x
		#cam_y = target_y
		#
		#cam_movement.tween_property(camera, "position", Vector2(cam_x, cam_y), duration)
		#await cam_movement.finished
		#cam_movement.kill()
		#overidden = false
func _player_controlled():
	var input_direction = Input.get_vector(player.inputs.Left, 
		player.inputs.Right, player.inputs.Up, player.inputs.Down)
	
	var target_x : float = 0
	var target_y : float = 0
	
	if player.main_vars.other_vars.camera_follow:
		if input_direction.x == 0:
			target_x = indicator_center.position.x
		elif input_direction.x > 0:
			target_x = indicator_right.position.x
		elif input_direction.x < 0:
			target_x = indicator_left.position.x
		
		if input_direction.y == 0:
			target_y = indicator_center.position.y
		elif input_direction.y > 0:
			target_y = indicator_down.position.y
		elif input_direction.y < 0:
			target_y = indicator_up.position.y
	else:
		target_y = indicator_center.position.y
		target_x = indicator_center.position.x
	
	
	if target_x != camera.position.x or target_y != camera.position.y:
		var cam_movement = get_tree().create_tween()
		cam_movement.set_ease(Tween.EASE_IN_OUT)
		cam_movement.set_trans(Tween.TRANS_SINE)
		
		camera.position = Vector2(target_x, target_y)
		
		cam_movement.tween_property(camera, "position", Vector2(target_x, target_y), 0.5)
