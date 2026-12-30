extends Effect

const SPILL = preload("uid://biwyn4ai61hwm")

var player_stats := {}
var spilled = false
var working := true

func _effect_ready():
	nodes.get("sprite").animation_finished.connect(func():
		if nodes.get("sprite").animation == "Emptying" && working:
			nodes.get("sprite").play("Empty")
			spilled = true
			Signals.spawn_projectile.emit([SPILL, interactable.position, 0.0, 0.0, ["Liquid Drum"]])
		elif nodes.get("sprite").animation == "Emptying" && !working:
			nodes.get("sprite").play("Empty")
			spilled = true)
		
			#for i in interactable.players:
				#_stick_player(i))

func _trigger(player : Player):
	if !spilled && working:
		nodes.get("sprite").speed_scale = count
		nodes.get("sprite").play("Emptying")
	elif !spilled && !working:
		player._change_main_vars("speed", 200)
		nodes.get("sprite").play("Emptying")
		nodes.get("sprite").speed_scale = 3
