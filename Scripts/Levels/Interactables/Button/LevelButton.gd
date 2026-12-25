extends Interactable

signal just_pressed(body : Player)
signal just_exited(body : Player)

var pressed = false

func _interactable_ready() -> void:
	position = data.get("Position")
	_stick_to_ground()
	
	
	
	area.body_entered.connect(_player_entered)
	if !data.get("Permanent"):
		area.body_exited.connect(_player_exited)

func _player_entered(body : Player) -> void:
	if !pressed:
		Signals.play_audio.emit(2)
		sprite.play("pressed")
		just_pressed.emit(body)
		pressed = true

func _player_exited(body : Player) -> void:
	if pressed:
		sprite.play("default")
		just_exited.emit(body)
		pressed = false
