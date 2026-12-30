extends Effect

@export var emitters : Array[GPUParticles2D] = []

var players : Array[Player] = []
var tweener

var wait_time = 2

var working = true

func _effect_ready():
	nodes.set("timer", Timer.new())
	add_child(nodes.get("timer"))
	nodes.get("timer").timeout.connect(_sabotage_worked)
	nodes.get("timer").wait_time = wait_time

func _trigger(player : Player):
	if !nodes.get("sprite").animation == "Full":
		return
	
	active = true
	
	if players.is_empty():
		nodes.get("timer").start()
		tweener = get_tree().create_tween()
		tweener.tween_property(nodes.get("progressbar"), "value", 100, wait_time)
		nodes.get("progressbar").visible = true
	
	players.append(player)
	nodes.get("sprite").play("interactable")
func _player_entered(_player : Player):
	if !nodes.get("sprite").animation == "Full":
		return
func _player_exited(player : Player):
	if !active or !working:
		return
	
	working = false
	
	players.erase(player)
	
	if players.is_empty():
		nodes.get("sprite").play("Full")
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
	
	nodes.get("spill_effect").working = false
	nodes.get("sprite").play("Full")
	nodes.get("progressbar").visible = false
