extends Effect

var players : Array[Player] = []
var interaction_inputs : Array[String] = []

var tweener

func _effect_ready():
	nodes.set("timer", Timer.new())
	add_child(nodes.get("timer"))
	nodes.get("timer").timeout.connect(_sabotage_worked)
	nodes.get("timer").wait_time = 5

func _player_entered(player : Player):
	if players.is_empty():
		nodes.get("timer").start()
		tweener = get_tree().create_tween()
		tweener.tween_property(nodes.get("progressbar"), "value", 100, 5)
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
	$"../Landing".emitting = true
	nodes.get("sprite").visibe = false
	await get_tree().create_timer(1).timeout
	interactable.queue_free()
	
