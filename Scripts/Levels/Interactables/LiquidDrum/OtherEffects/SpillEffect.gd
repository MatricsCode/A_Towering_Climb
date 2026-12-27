extends Effect

const SPILL = preload("uid://biwyn4ai61hwm")

var player_stats := {}
var spilled = false

func _effect_ready():
	nodes.get("sprite").animation_finished.connect(func():
		if nodes.get("sprite").animation == "Emptying":
			nodes.get("sprite").play("Empty")
			spilled = true
			Signals.spawn_projectile.emit([SPILL, interactable.position, 0.0, 0.0, ["Liquid Drum"]]))
			
			#for i in interactable.players:
				#_stick_player(i))

func _player_entered(player : Player):
	if !spilled:
		nodes.get("sprite").speed_scale = count
		nodes.get("sprite").play("Emptying")
