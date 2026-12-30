extends Interactable

@export var buttons : Array

var all_buttons_active : Array[bool]

var active := false
var inverse := false

# Called when the node enters the scene tree for the first time.
func _interactable_ready() -> void:
	for i in data.get("Target"):
		all_buttons_active.append(false)
		var button = get_parent().get_child(i)
		buttons.append(button)
		
		button.just_pressed.connect(func(_body : Player):
			all_buttons_active.erase(false)
			all_buttons_active.append(true)
			if !all_buttons_active.has(false) && !inverse:
				$AnimationPlayer.play("OpenDoor")
			elif !all_buttons_active.has(false) && inverse:
				$AnimationPlayer.play("OpenDoor"))
		button.just_exited.connect(func(_body : Player):
			all_buttons_active.erase(false)
			all_buttons_active.append(true)
			if !all_buttons_active.has(false) && !inverse:
				$AnimationPlayer.play_backwards("OpenDoor")
			elif !all_buttons_active.has(false) && inverse:
				$AnimationPlayer.play("OpenDoor"))
	
	position = data.get("Position")
	if data.has("inverse"):
		inverse = data.get("inverse")
