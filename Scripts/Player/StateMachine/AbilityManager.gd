extends Node

@export var player : Player
@export var sprite : AnimatedSprite2D
@export var detectors : Node2D
@export var particle_effects : Node2D

var main_vars_reset = []

func _ready():
	player.update_source.connect(_update)
	
	Signals.lobby_start_game.connect(func():
		for i in get_children():
			i.queue_free()
		player.current_state = player.States.OVERIDDEN)
	Signals.start_anim_finished.connect(_update)
	
	for dict in player.main_vars.values():
		for value in dict.values():
			main_vars_reset.append(value)

func _update():
	for i in get_children():
		i._remove()
	
	await get_tree().create_timer(0.1).timeout
	
	_add_ability(player.player_source.main_ability, "Main")
	for script in player.player_source.passive_abilities:
		_add_ability(script, "Passive")
	_add_ability(player.player_source.secret_ability, "Secret")
	
	_sort_abilities()


func _add_ability(script : Script, ability_type : String):
	var ability = Ability.new()
	
	ability.set_script(script)
	ability.player = player
	ability.sprite = sprite
	ability.detectors = detectors
	ability.particle_effects = particle_effects
	
	var ability_name : String = ""
	var search_dict : Dictionary = {}
	
	if ability_type == "Main":
		search_dict = GlobalScript.MAIN_ABILITIES
		ability.increased_power = 1.0
	elif ability_type == "Passive":
		search_dict = GlobalScript.PASS_ABILITIES
		ability.increased_power = player.player_source.passive_abilities.count(script)
	elif ability_type == "Secret":
		search_dict = GlobalScript.SECRET_ABILITIES
		ability.increased_power = 1.0
	
	for i in search_dict.size():
		if search_dict.values().get(i) == script:
			ability_name = search_dict.keys().get(i)
	
	
	add_child(ability)
	
	ability.name = ability_name

func _reset_player_to_normal():
	var count = 0
	
	for dict : String in player.main_vars.keys():
		for value in player.main_vars.get(dict).keys():
			player.main_vars.get(dict).set(value, main_vars_reset.get(count))
			count += 1

## This is most definetly the most overcomplicated system in my entire game (to date) 
## but I don't have the headroom to make it preaty right now. First make it work, then look away!
func _sort_abilities():
	var kill_list := []
	
	var current_ability_scripts := []
	var current_ability_nodes := []
	var scripts_to_delete := []
	
	for nodes in get_children():
		current_ability_scripts.append(nodes.get_script())
		current_ability_nodes.append(nodes)
	
	for script in current_ability_scripts:
		if current_ability_scripts.count(script) > 1 && !scripts_to_delete.has(script):
			scripts_to_delete.append(script)
	
	var delete_index = []
	
	for script in scripts_to_delete:
		var first_index = current_ability_scripts.find(script)
		var index_count = 0
		for y in current_ability_scripts:
			if y == script && index_count != first_index:
				delete_index.append(index_count)
			index_count += 1
	
	for i in delete_index:
		kill_list.append(current_ability_nodes.get(i))
		current_ability_scripts.remove_at(i)
		current_ability_nodes.remove_at(i)
	
	for node in kill_list:
		if !node.removing:
			node._remove()
