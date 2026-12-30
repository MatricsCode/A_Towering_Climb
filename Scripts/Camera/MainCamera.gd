extends Node2D

@export var player_node : Node2D
@export var item_node : Node2D
@export var win_node : Node2D

@export var cam_move : Node

var player_number : int

@onready var cam = $Camera2D
@onready var timer = $Timer

enum States {STARTING_ANIMATION, FOLLOWING_PLAYER, FINISHED, PAUSED, OVERIDDEN}
var current_state := States.OVERIDDEN

var cam_x : float = 0
var cam_y : float = 0

var player : Player = null
var viewing_player : Player = null

var move_time : float = 2
var zoom_time : float = 3

var last_state 

var stop_shaking := false

var animation_playing := false

var inputs := {}

# Called when the node enters the scene tree for the first time.
func _ready():
	current_state = States.OVERIDDEN
	
	Signals.paused.connect(func(is_paused : bool):
		if is_paused:
			cam.position = Vector2.ZERO
			last_state = current_state
			current_state = States.PAUSED)
	Signals.lobby_start_game.connect(_start_animation)
	Signals.lobby_finished_game.connect(func(winner : Player):
		current_state = States.FINISHED
		viewing_player = winner
		_finished(winner)
		
		await Signals.vignette
		await get_tree().create_timer(1.0).timeout
		viewing_player = player
		current_state = States.FOLLOWING_PLAYER)
		#cam.position = indicator_center.position)
	
	_configure_inputs()

func _physics_process(_delta):
	match current_state:
		States.STARTING_ANIMATION:
			pass
		
		States.FOLLOWING_PLAYER:
			if player != null:
				position = player.position
		
		States.FINISHED:
			pass


func _start_animation():
	cam_move.is_active = false
	if player == null:
		current_state = States.OVERIDDEN
		return
	
	current_state = States.STARTING_ANIMATION
	var start_anim : Tween
	
	Signals.vignette.emit(0.5,1)
	await get_tree().create_timer(0.5).timeout
	position = Vector2.ZERO
	cam.zoom = Vector2(0.25,0.25)
	await get_tree().create_timer(1.5).timeout
	
	start_anim = get_tree().create_tween()
	start_anim.set_parallel()
	start_anim.set_ease(Tween.EASE_OUT)
	start_anim.tween_property(self, "position", Vector2(0,0), 2)
	start_anim.tween_property(cam, "zoom", Vector2(0.5,0.5), 2)
	
	await start_anim.finished
	
	Signals.start_camera_zoom_finished.emit()
	cam_move.is_active = true
	current_state = States.FOLLOWING_PLAYER
func _finished(winner : Player):
	var tweener = get_tree().create_tween()
	tweener.set_parallel()
	tweener.set_ease(Tween.EASE_OUT)
	tweener.tween_property(self, "position", winner.position, 0.5)
	tweener.tween_property(cam, "zoom", Vector2(0.4, 0.4), 0.5)
	
	await get_tree().create_timer(2).timeout
	
	tweener = get_tree().create_tween()
	tweener.set_parallel()
	tweener.set_ease(Tween.EASE_OUT)
	tweener.tween_property(self, "position", Vector2(0,0), 2)
	tweener.tween_property(cam, "zoom", Vector2(0.5,0.5), 2)
	
	pass

func _zoom(zoom_level : float, time : float):
	var tweener = get_tree().create_tween()
	tweener.set_ease(Tween.EASE_OUT)
	
	tweener.tween_property(cam, "zoom", Vector2(zoom_level,zoom_level), time)

func _configure_inputs():
	var all_inputs = InputMap.get_actions()
	var search_for = str("P", player_number, "_")
	
	var current_inputs = []
	
	for input in all_inputs:
		if input.contains(search_for):
			current_inputs.append(input)
	
	for input in current_inputs:
		var current_input = input.split("_")
		inputs[current_input[1]] = input
	
	return true
