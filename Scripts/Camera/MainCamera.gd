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

var bouncing_time = 0

var easing :float = 1.0

var cam_x : float = 0
var cam_y : float = 0

var player : Player = null
var viewing_player : Player = null

var move_time : float = 2
var zoom_time : float = 3

var finish_tweener : Tween
var finish_tweener2 : Tween
var finish_tweener3 : Tween

var last_state 

var stop_shaking := false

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
		current_state = States.FOLLOWING_PLAYER
		
		cam.zoom = Vector2(0.5,0.5))
		#cam.position = indicator_center.position)
	
	

func _physics_process(_delta):
	match current_state:
		States.STARTING_ANIMATION:
			pass
		States.FOLLOWING_PLAYER:
			_following_player()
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
	
	#start_anim.kill()
	#start_anim = get_tree().create_tween()
	#start_anim.set_ease(Tween.EASE_OUT)
	#start_anim.tween_property(self, "position", Vector2(0,0), 2)
	#
	#await get_tree().create_timer(2.2).timeout
	#start_anim.kill()
	#start_anim = get_tree().create_tween()
	#start_anim.set_ease(Tween.EASE_OUT)
	#start_anim.tween_property(self, "position", Vector2(0,-7000), 2)
	#
	#await get_tree().create_timer(2.2).timeout
	start_anim = get_tree().create_tween()
	start_anim.set_parallel()
	start_anim.set_ease(Tween.EASE_OUT)
	start_anim.tween_property(self, "position", Vector2(0,0), 2)
	start_anim.tween_property(cam, "zoom", Vector2(0.5,0.5), 2)
	#start_anim.tween_property(cam, "position", indicator_center.position, 2)
	
	await start_anim.finished
	
	#if !get_parent().is_class("Player"):
		#for finding_player in player_node.get_children():
			#if finding_player is CharacterBody2D:
				#if finding_player.player_source.steam_ID == Steam.getSteamID():
					#player = finding_player
	
	Signals.start_camera_zoom_finished.emit()
	cam_move.is_active = true
	current_state = States.FOLLOWING_PLAYER
func _following_player():
	position = player.position
func _finished(winner : Player):
	var tweener = get_tree().create_tween()
	tweener.set_parallel()
	tweener.set_ease(Tween.EASE_OUT)
	tweener.tween_property(self, "position", winner.position, 0.5)
	#tweener.tween_property(cam, "position", Vector2(indicator_center.position.x,
		#indicator_center.position.y + 50) , 0.5)
	tweener.tween_property(cam, "zoom", Vector2(0.4, 0.4), 0.5)
	
	pass

func _zoom(zoom_level : float, time : float):
	var tweener = get_tree().create_tween()
	tweener.set_ease(Tween.EASE_OUT)
	
	tweener.tween_property(cam, "zoom", Vector2(zoom_level,zoom_level), time)


#func _on_timer_timeout():
	#var count = 0
	#if count >= duration * 100:
		#return
	#else:
		#cam.offset = Vector2(randf_range(intensity*-1,intensity),randf_range(intensity*-1,intensity)) * direction
