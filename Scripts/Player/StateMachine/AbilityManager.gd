extends Node

@export var player : Player
@export var sprite : AnimatedSprite2D
@export var detectors : Node2D
@export var particle_effects : Node2D

var double_abilities := {}

func _ready():
	player.update_source.connect(_update)
	
	Signals.lobby_start_game.connect(func():
		for i in get_children():
			i.queue_free()
		player.current_state = player.States.OVERIDDEN)
	Signals.start_anim_finished.connect(_update)

func _update():
	for i in get_children():
		i.queue_free()
	
	await get_tree().create_timer(0.01).timeout
	
	_add_ability(player.player_source.main_ability, "Main")
	for script in player.player_source.passive_abilities:
		_add_ability(script, "Passive")
	_add_ability(player.player_source.secret_ability, "Secret")
	
	var to_delete := []
	
	for i in get_children():
		if i.name.contains("2"):
			to_delete.append(i)
	
	for i in get_children():
		if to_delete.has(i):
			i.queue_free()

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
	elif ability_type == "Passive":
		search_dict = GlobalScript.PASS_ABILITIES
	elif ability_type == "Secret":
		search_dict = GlobalScript.SECRET_ABILITIES
	
	for i in search_dict.size():
		if search_dict.values().get(i) == script:
			ability_name = search_dict.keys().get(i)
	
	ability.increased_power = player.player_source.passive_abilities.count(script)
	
	
	add_child(ability)
	
	ability.name = ability_name
