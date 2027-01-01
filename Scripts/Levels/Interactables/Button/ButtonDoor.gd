extends Interactable

@export var anim_player : AnimationPlayer
@export var collision_body : StaticBody2D

var buttons : Array
var all_buttons_active : Array[bool]

var active := false
var inverse := false

var is_closing := false
var can_close := false

# Called when the node enters the scene tree for the first time.
func _interactable_ready() -> void:
	_stick_to_ground()
	
	if data.has("Inverse"):
		inverse = data.get("Inverse")
		if inverse:
			anim_player.play("OpenDoor")
	if data.has("Rotation"):
		collision_body.set_collision_layer_value(2, true)
	
	for i in data.get("Target"):
		all_buttons_active.append(false)
		var button = get_parent().get_child(i)
		buttons.append(button)
		
		button.just_pressed.connect(func(_body : Player):
			all_buttons_active.erase(false)
			all_buttons_active.append(true)
			
			if !all_buttons_active.has(false) && !inverse:
					anim_player.play("OpenDoor")
			elif !all_buttons_active.has(false) && inverse:
				if can_close:
					anim_player.play_backwards("OpenDoor")
				else:
					is_closing = true)
		button.just_exited.connect(func(_body : Player):
			all_buttons_active.erase(false)
			all_buttons_active.append(true)
			
			if !all_buttons_active.has(false) && !inverse:
				if can_close:
					anim_player.play_backwards("OpenDoor")
				else:
					is_closing = true
			elif !all_buttons_active.has(false) && inverse:
				anim_player.play("OpenDoor"))
	
	area.body_entered.connect(func(player : Player):
		players.append(player)
		can_close = false)
	area.body_exited.connect(func(player : Player):
		players.erase(player)
		if players.is_empty():
			can_close = true
			
			if is_closing:
				anim_player.play_backwards("OpenDoor")
				is_closing = false)
