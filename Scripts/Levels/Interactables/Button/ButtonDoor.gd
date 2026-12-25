extends Interactable

@export var buttons : Array

var all_buttons_active : Array[bool]

var active = false

# Called when the node enters the scene tree for the first time.
func _interactable_ready() -> void:
	for i in data.get("Target"):
		all_buttons_active.append(false)
		var button = get_parent().get_child(i)
		buttons.append(button)
		
		button.just_pressed.connect(func(_body : Player):
			all_buttons_active.erase(false)
			all_buttons_active.append(true)
			if !all_buttons_active.has(false):
				$AnimationPlayer.play("OpenDoor"))
		button.just_exited.connect(func(_body : Player):
			all_buttons_active.erase(false)
			all_buttons_active.append(true)
			if !all_buttons_active.has(false):
				$AnimationPlayer.play_backwards("OpenDoor"))
	
	position = data.get("Position")
