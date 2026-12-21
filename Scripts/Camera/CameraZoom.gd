extends Node

@export var camera_controller : Node2D
@export var camera : Camera2D

func _ready():
	Signals.shake_screen.connect(_shake)

func _shake(player : int, intensity : float, duration : float, _direction : Vector2, recession : float):
	if player == camera_controller.player_number:
		var tweener = get_tree().create_tween()
		tweener.tween_property(camera, "zoom", Vector2(0.5+intensity/2, 0.5+intensity/2), duration)
		await tweener.finished
		tweener.kill()
		tweener = get_tree().create_tween()
		tweener.tween_property(camera, "zoom", Vector2(0.5,0.5), recession)
