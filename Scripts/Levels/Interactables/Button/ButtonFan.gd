extends Interactable

var buttons : Array
var all_buttons_active : Array[bool]

var active := false

var active_time : float = -1.0

var vertical_offset : float = 0.0
var acceleration : float = 0.0
var max_speed : float = 0.0

var inputs : Dictionary[Player, Array] = {}

var activation_timer : Timer

func _interactable_ready() -> void:
	print(data.get("Active_Time"))
	
	active_time = data.get("Active_Time", -1.0)
	vertical_offset = data.get("Vertical_Offset") if data.get("Vertical_Offset") > 0 else data.get("Vertical_Offset") * -1
	acceleration = data.get("Acceleration", 20.0)
	max_speed = data.get("Max_Speed", 20.0)
	
	if active_time != -1.0:
		activation_timer = Timer.new()
		add_child(activation_timer)
		activation_timer.wait_time = active_time
		activation_timer.timeout.connect(_timeout)
	
	for i in data.get("Target"):
		all_buttons_active.append(false)
		var button = get_parent().get_child(i)
		buttons.append(button)
		
		button.just_pressed.connect(func(_body : Player):
			all_buttons_active.erase(false)
			all_buttons_active.append(true)
			
			if !all_buttons_active.has(false):
				area.body_entered.connect(_add_player)
				area.body_exited.connect(_remove_player)
				active = true
				sprite.play("working")
				activation_timer.start())
		button.just_exited.connect(func(_body : Player):
			if all_buttons_active.has(false):
				area.body_entered.disconnect(_add_player)
				area.body_exited.disconnect(_remove_player)
			
			all_buttons_active.erase(true)
			all_buttons_active.append(false)
			active = false
			sprite.play("default"))
	
	var collision : CollisionShape2D = area.get_child(0)
	collision.position.y = (vertical_offset / 2) * -1
	collision.shape.size.y = vertical_offset

func _process(_delta):
	if !active:
		return
	
	for player in inputs.keys():
		var movement_axis = Input.get_axis(inputs.get(player).get(0), inputs.get(player).get(1))
		
		player.velocity.x = player.main_vars.ground_vars.speed * movement_axis
		if movement_axis == 1:
			player.sprite.flip_h = false
		elif movement_axis == -1:
			player.sprite.flip_h = true
		player.velocity.y -= acceleration
		player.velocity.y = clamp(player.velocity.y, -max_speed, max_speed)

func _add_player(player : Player):
	players.append(player)
	player._reset_main_vars()
	player.air.fall_speed = 25
	player.current_state = player.States.OVERIDDEN
	player.sprite.play("glide")
	
	inputs[player] = [player.inputs.get("Left"), player.inputs.get("Right")]
func _remove_player(player : Player):
	if !active:
		return
	players.erase(player)
	inputs.erase(player)
	player.current_state = player.States.AIR

func _timeout():
	active = false
	area.body_entered.disconnect(_add_player)
	area.body_exited.disconnect(_remove_player)
	for player in players:
		_remove_player(player)
	sprite.play("default")
