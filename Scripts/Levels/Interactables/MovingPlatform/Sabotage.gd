extends Effect

@export var emitters : Array[GPUParticles2D] = []

var players : Array[Player] = []

var tweener

var wait_time = 2

var was_moving : bool = true

var working : bool = true

func _effect_ready():
	nodes.set("timer", Timer.new())
	add_child(nodes.get("timer"))
	nodes.get("timer").timeout.connect(_sabotage_worked)
	nodes.get("timer").wait_time = wait_time
	
	nodes.get("move_effect").finished_moving.connect(func():
		if was_moving && active:
			nodes.get("move_effect").path_follower = interactable.alternate_paths.get(randi_range(0, interactable.alternate_paths.size()-1))
			was_moving = false)

func _trigger(player : Player):
	if !working:
		return
	
	if players.is_empty():
		nodes.get("timer").start()
		tweener = get_tree().create_tween()
		tweener.tween_property(nodes.get("progressbar"), "value", 100, wait_time)
		nodes.get("progressbar").visible = true
	
	active = true
	
	players.append(player)
	nodes.get("sprite").play("interactable")
	nodes.get("sprite2").play("interactable")
func _player_exited(player : Player):
	if !players.has(player):
		return
	
	if nodes.get("move_effect").active && nodes.get("move_effect").current_state != nodes.get("move_effect").States.WAITING:
		_sabotage_worked()
	
	players.erase(player)
	
	if players.is_empty():
		nodes.get("sprite").play("default")
		nodes.get("sprite2").play("default")
		nodes.get("timer").stop()
		tweener.kill()
		nodes.get("progressbar").value = 0
		nodes.get("progressbar").visible = false
	
	set_process_mode(PROCESS_MODE_DISABLED)

func _sabotage_worked():
	if !active or !working:
		return
	
	working = false
	
	var emitter_active = false
	
	for i in emitters:
		var active_range : int = 0
		
		if emitter_active: active_range = randi_range(0,4)
		else: active_range = randi_range(0,1)
		
		if active_range == 0:
			emitter_active = true
			i.emitting = true
	if emitter_active:
		emitters.get(randi_range(0, emitters.size()-1)).emitting = true
	
	if !nodes.get("move_effect").active:
		nodes.get("move_effect").path_follower = interactable.alternate_paths.get(randi_range(0, interactable.alternate_paths.size()-1))
	else:
		was_moving = true
	nodes.get("sprite").play("default")
	nodes.get("sprite2").play("default")
	nodes.get("progressbar").visible = false
