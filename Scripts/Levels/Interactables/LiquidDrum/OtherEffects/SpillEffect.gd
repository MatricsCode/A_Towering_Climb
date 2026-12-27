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
	if spilled: Signals.spawn_projectile.emit([SPILL, interactable.position, 0.0, 0.0, ["Liquid Drum"]]) #_stick_player(player)
	else: 
		nodes.get("sprite").speed_scale = count
		nodes.get("sprite").play("Emptying")
#func _player_exited(player : Player):
	#if spilled: _unstick_player(player)

#func _stick_player(player : Player):
	#var stop_vars = func():
		#player.current_state = player.States.GROUND
		#player.main_vars.other_vars.ability_overide = true
		#player.main_vars.other_vars.can_switch = false
		#player.reset_abilities.emit()
		#player_stats[player] = [player.main_vars.ground_vars.speed]
		#player.main_vars.ground_vars.speed = 200 / count
		#player.velocity = Vector2.ZERO
	#
	#player.position.y = interactable.position.y
	#
	#await get_tree().create_timer(0.02).timeout
	#if interactable.players.find(player) != -1:
		#stop_vars.call()
#func _unstick_player(player : Player):
	#if player_stats.keys().find(player) == -1:
		#return
	#
	#player.main_vars.ground_vars.speed = player_stats.get(player).get(0)
	#player.main_vars.other_vars.can_switch = true
	#player.main_vars.other_vars.ability_overide = false
