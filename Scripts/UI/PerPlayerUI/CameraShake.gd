extends Control

@export var per_player_UI : Control
@export var vignette : TextureRect
@export var darkness : TextureRect
var timer : Timer

var recession_time : float

func _ready():
	timer = Timer.new()
	add_child(timer)
	
	Signals.shake_screen.connect(_shake_screen)
	timer.timeout.connect(_reset_screen)

func _shake_screen(player : int, intensity : float, duration : float, _direction : Vector2, recession : float):
	timer.wait_time = duration
	recession_time = recession
	timer.start()
	
	_darken_screen(player, intensity, duration)

func _darken_screen(player : int, intensity : float, duration : float):
	if per_player_UI.player != player:
		return
	
	var tweener = get_tree().create_tween()
	tweener.tween_property(darkness, "modulate", Color.from_rgba8(0,0,0,int(255*intensity)), duration)

func _reset_screen():
	var tweener2 = get_tree().create_tween()
	tweener2.tween_property(darkness, "modulate", Color.from_rgba8(0,0,0,0), recession_time)

#func _screen_shake(player : int, intensity : float, duration : float, _direction : Vector2, recession : float):
	#if per_player_UI.player != player:
		#return
	#
	#if tweener != null:
		#tweener.kill()
	#
	#tweener = get_tree().create_tween()
	#if offset < intensity: tweener.tween_property(self, "offset", intensity, 0.05)
	#else: tweener.kill()
	#await get_tree().create_timer(duration + 0.05).timeout
	#
	#if tweener.is_valid():
		#tweener.kill()
	#tweener = get_tree().create_tween()
	#tweener.tween_property(self, "offset", intensity, recession)
