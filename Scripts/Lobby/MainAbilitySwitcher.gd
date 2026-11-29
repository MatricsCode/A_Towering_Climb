extends Area2D

var players = []

const MAIN_ABILITIES = {"Ram" : preload("uid://b0imh5jcjfvpr"), "ClimbersHook" : preload("uid://d1orsl3fcwm7b"),
	"Punch": preload("uid://dguxchtm12cvo")}#, "Bean Projectile" : preload("uid://43xq3swqbxdi")}
const PASS_ABILITIES = {"Glide" : preload("uid://d0y0w2hbe3jwq"), "DrumKey" : preload("uid://cx4jckeql12mb"), 
	"Eating Beans" : preload("uid://clix5xqay4du2")}#, "Spilling Beans" : preload("uid://1pvjkp0rf4rn")}
const SPRITES = {"Baker" : preload("uid://bl7fd60qs8x7s"), "Climber" : preload("uid://c2turr7b108g7"), 
	"Climber 2" : preload("uid://cfoxbudysmmgk")}
const SPRITE_THEME = [preload("uid://d0fl0yg8b5iq2"), preload("uid://c5qlnyqt7qlc3"), 
	preload("uid://s0cgft0kbrqu")]
const SECRET_ABILITIES = []

@export_enum("Passive", "Main", "Sprite") var ability : int = 0
@export var nodes : Dictionary[String, Node]

var editing_players = []
var local_players_present = {}

# Called when the node enters the scene tree for the first time.
func _ready():
	body_entered.connect(func(body : Player):
		body.main_vars.other_vars.ability_overide = true
		body.reset_abilities.emit()
		if body.player_source.steam_ID == Steam.getSteamID():
			local_players_present[body.player_source.player_number] = body
		players.append(body)
		_show_interactables())
	body_exited.connect(func(body):
		body.main_vars.other_vars.ability_overide = false
		if body.player_source.steam_ID == Steam.getSteamID():
			local_players_present.erase(body.player_source.player_number)
		players.erase(body)
		_show_interactables())
	
	for i in nodes.values():
		i.visible = true
	
	_show_normal_text()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if Input.is_action_just_pressed("P1_Interact") and local_players_present.keys().has(1):
		_editing_player(local_players_present.get(1))
	elif Input.is_action_just_pressed("P2_Interact") and local_players_present.keys().has(2):
		_editing_player(local_players_present.get(2))
	elif Input.is_action_just_pressed("P3_Interact") and local_players_present.keys().has(3):
		_editing_player(local_players_present.get(3))
	
	for player in editing_players:
		if Input.is_action_just_pressed(player.inputs.Left):
			_change_ability(-1, player)
		elif Input.is_action_just_pressed(player.inputs.Right):
			_change_ability(1, player)

func _editing_player(player : Player):
	if editing_players.has(player):
		player.current_state = player.States.GROUND
		editing_players.erase(player)
		
		player._status_effect_update(false, "")
	else:
		player.current_state = player.States.PAUSED
		editing_players.append(player)
		player._status_effect_update(true, null)
		Networking._send_data(player, false)
		
		## These lines search for the correct ability/sprite name in and show it on
		## The players secondary text field
		if ability == 1:
			var all_abilities = MAIN_ABILITIES.values()
			var index = all_abilities.find(player.player_source.main_ability)
			player._status_effect_update(false, MAIN_ABILITIES.keys()[index])
		elif ability == 0:
			var all_abilities = PASS_ABILITIES.values()
			var index = all_abilities.find(player.player_source.passive_ability)
			player._status_effect_update(false, PASS_ABILITIES.keys()[index])
		else:
			var all_sprites = SPRITES.values()
			var index = all_sprites.find(player.player_source.sprite_frame)
			player._status_effect_update(false, SPRITES.keys()[index])
	
	_show_interactables()
	_show_inputs()
func _change_ability(direction : int, player : Player):
	var counter = func(number : int, size : int):
		if number + direction > size:
			number = 0
		elif number + direction < 0:
			number = size
		else:
			number = number + direction
		return number
	
	if ability == 1:
		var all_abilities = MAIN_ABILITIES.values()
		var index = all_abilities.find(player.player_source.main_ability)
		var current_ability = MAIN_ABILITIES.keys().get(counter.call(index, MAIN_ABILITIES.size()-1))
		player.player_source.main_ability = MAIN_ABILITIES[current_ability]
		player._status_effect_update(false, current_ability)
	elif ability == 0:
		var all_abilities = PASS_ABILITIES.values()
		var index = all_abilities.find(player.player_source.passive_ability)
		var current_ability = PASS_ABILITIES.keys().get(counter.call(index, PASS_ABILITIES.size()-1))
		player.player_source.passive_ability = PASS_ABILITIES[current_ability]
		player._status_effect_update(false, current_ability)
	else:
		var all_sprites = SPRITES.values()
		var index = all_sprites.find(player.player_source.sprite_frame)
		index = counter.call(index, SPRITES.size()-1)
		var current_sprite = SPRITES.keys().get(index)
		player.player_source.sprite_frame = SPRITES[current_sprite]
		player.player_source.slider_theme = SPRITE_THEME[index]
		player._status_effect_update(false, current_sprite)
	
	player.update_source.emit()

func _inputs(_event):
	var local_players = {}
	for i in players:
		if i.player_source.steam_ID == Steam.getSteamID():
			local_players[i.player_source.player_number+1] = i
	
	if Input.is_action_just_pressed("P1_Ability") and local_players.keys().has(1):
		editing_players.append(local_players.get(1))
	elif Input.is_action_just_pressed("P2_Ability") and local_players.keys().has(2):
		editing_players.append(local_players.get(2))
	elif Input.is_action_just_pressed("P3_Ability") and local_players.keys().has(3):
		editing_players.append(local_players.get(3))
	elif Input.is_action_just_pressed("P4_Ability") and local_players.keys().has(4):
		editing_players.append(local_players.get(4))

func _show_normal_text():
	if ability == 0: nodes.get("AbilitiesText").text = "[shake]Passive Abilities"
	elif ability == 1: nodes.get("AbilitiesText").text = "[wave amp=100.0 intensity=500.0]Main Abilities"
	elif ability == 2: nodes.get("AbilitiesText").text = "[tornado]Outfits"
func _show_interactables():
	var inputs : Array[Array] = []
	
	for player_inputs in local_players_present.values():
		if editing_players.find(players) != -1:
			break
		
		inputs.append([])
		
		var interact_text = InputMap.action_get_events(player_inputs.inputs.get("Interact"))
		for i in interact_text:
			inputs.get(inputs.size()-1).append(_dissect_input_text(str(i)))
	
	var final_text = ""
	
	for text in inputs:
		var temp_text = ""
		for keys in text:
			temp_text = str(temp_text, ", ", keys) if temp_text.length() > 0 else keys
		final_text = str(final_text, temp_text, "\n")
	
	nodes.get("AbilitiesText").text = final_text
	
	if final_text == "":
		_show_normal_text()
func _show_inputs():
	var local_editing_players = []
	var local_players = local_players_present.values()
	for i in local_players:
		if editing_players.find(i) != -1:
			local_editing_players.append(i)
	
	var final_left_text = ""
	var final_right_text = ""
	
	for player in local_editing_players:
		var player_left_input = InputMap.action_get_events(player.inputs.get("Left"))
		var player_right_input = InputMap.action_get_events(player.inputs.get("Right"))
		
		var player_left_array = []
		var player_right_array = []
		
		for i in player_left_input:
			player_left_array.append(_dissect_input_text(str(i)))
		for i in player_right_input:
			player_right_array.append(_dissect_input_text(str(i)))
		
		for text in player_left_array:
			var temp_text = ""
			temp_text = text if temp_text.is_empty() else str(temp_text, ", ", text)
			final_left_text = str(final_left_text, temp_text)
		for text in player_right_array:
			var temp_text = ""
			temp_text = text if temp_text.is_empty() else str(temp_text, ", ", text)
			final_right_text = str(final_right_text, temp_text)
		
		final_left_text = str(final_left_text, "\n")
		final_right_text = str(final_right_text, "\n")
	
	nodes.get("LeftText").text = final_left_text
	nodes.get("RightText").text = final_right_text

func _dissect_input_text(input_text : String) -> String:
	if input_text.containsn("InputEventKey"):
		var temp_array = input_text.split("(")
		input_text = temp_array.get(1)
		temp_array = input_text.split(")")
		input_text = temp_array.get(0)
		temp_array = input_text.split(",")
		input_text = temp_array.get(0)
	
	elif input_text.containsn("InputEventJoypadButton"):
		var temp_array = input_text.split("=")
		input_text = temp_array.get(1)
		temp_array = input_text.split(",")
		input_text = temp_array.get(0)
		input_text = str("JoyPad Button : ", input_text)
	
	elif input_text.containsn("InputEventJoypadMotion"):
		input_text = "Help :D"
	
	return input_text 
