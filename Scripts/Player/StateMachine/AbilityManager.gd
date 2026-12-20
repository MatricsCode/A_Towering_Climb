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
	
	if player.player_source.passive_abilities.get(0) == player.player_source.passive_abilities.get(1):
		_add_ability(player.player_source.passive_abilities.get(0), "Passive")
		get_child(get_child_count()-1).increased_power = 2
	else:
		for script in player.player_source.passive_abilities:
			_add_ability(script, "Passive")
	_add_ability(player.player_source.secret_ability, "Secret")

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
