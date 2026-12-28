extends Effect

var players : Array[Player] = []
var interaction_inputs : Array[String] = []

var tweener

var wait_time = 2

func _effect_ready():
	nodes.set("timer", Timer.new())
	add_child(nodes.get("timer"))
	nodes.get("timer").timeout.connect(_sabotage_worked)
	nodes.get("timer").wait_time = wait_time

func _player_entered(player : Player):
	if players.is_empty():
		nodes.get("timer").start()
		tweener = get_tree().create_tween()
		tweener.tween_property(nodes.get("progressbar"), "value", 100, wait_time)
		nodes.get("progressbar").visible = true
	
	players.append(player)
	nodes.get("sprite").play("interactable")
func _player_exited(player : Player):
	players.erase(player)
	
	if players.is_empty():
		nodes.get("sprite").play("default")
		nodes.get("timer").stop()
		tweener.kill()
		nodes.get("progressbar").value = 0
		nodes.get("progressbar").visible = false

func _sabotage_worked():
	$"../GPUParticles2D".emitting = true
	$"../GPUParticles2D2".emitting = true
	
	nodes.get("move_effect").path_follower = interactable.alternate_paths.get(interactable.alternate_paths.size()-1)
	nodes.get("sprite").play("default")
	nodes.get("progressbar").visible = false
