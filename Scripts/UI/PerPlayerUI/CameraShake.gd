extends Control

@export var per_player_UI : Control
@export var vignette : TextureRect
var timer : Timer

var texture : GradientTexture2D
var gradient : Gradient
var offset : float = 0

var tweener : Tween

func _ready():
	Signals.shake_screen.connect(_screen_shake)

	texture = vignette.texture
	gradient = texture.gradient

#func _physics_process(_delta):
	#vignette.texture.gradient.set_offset(0, offset)
	#
	#if Input.is_action_just_pressed("P1_Interact") && per_player_UI.player == 1:
		#_screen_shake(1, 0.5, 0.1, Vector2.ZERO, 0.1)

func _screen_shake(player : int, intensity : float, duration : float, _direction : Vector2, recession : float):
	if per_player_UI.player != player:
		return
	
	if tweener != null:
		tweener.kill()
	
	tweener = get_tree().create_tween()
	if offset < intensity: tweener.tween_property(self, "offset", intensity, 0.05)
	else: tweener.kill()
	await get_tree().create_timer(duration + 0.05).timeout
	
	if tweener.is_valid():
		tweener.kill()
	tweener = get_tree().create_tween()
	tweener.tween_property(self, "offset", intensity, recession)
