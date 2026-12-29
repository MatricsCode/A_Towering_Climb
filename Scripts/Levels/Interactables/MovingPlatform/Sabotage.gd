extends Effect

@export var emitters : Array[GPUParticles2D] = []
@export var move_effect : Effect

var players : Array[Player] = []
var interaction_inputs : Array[String] = []

var tweener

var wait_time = 2

func _effect_ready():
	nodes.set("timer", Timer.new())
	add_child(nodes.get("timer"))
	nodes.get("timer").timeout.connect(_sabotage_worked)
	nodes.get("timer").wait_time = wait_time

func _trigger(player : Player):
	if players.is_empty():
		if move_effect.active:
			nodes.get("timer").start()
		tweener = get_tree().create_tween()
		tweener.tween_property(nodes.get("progressbar"), "value", 100, wait_time)
		nodes.get("progressbar").visible = true
	
	players.append(player)
	nodes.get("sprite").play("interactable")
func _player_exited(player : Player):
	if !players.has(player):
		return
	
	if move_effect.active:
		_sabotage_worked()
	
	players.erase(player)
	
	if players.is_empty():
		nodes.get("sprite").play("default")
		nodes.get("timer").stop()
		tweener.kill()
		nodes.get("progressbar").value = 0
		nodes.get("progressbar").visible = false
	
	set_process_mode(PROCESS_MODE_DISABLED)

func _sabotage_worked():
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
	
	nodes.get("move_effect").path_follower = interactable.alternate_paths.get(randi_range(0, interactable.alternate_paths.size()-1))
	nodes.get("sprite").play("default")
	nodes.get("progressbar").visible = false
