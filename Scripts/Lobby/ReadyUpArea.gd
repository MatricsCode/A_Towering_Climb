extends Area2D

@export var TEST : Texture2D
@export var interaction_label : RichTextLabel

var players_present : Array[Player]
var local_players_present : Dictionary[int, Player]

func _ready():
	players_present = []
	
	body_entered.connect(func(body : Player):
		players_present.append(body)
		local_players_present[body.player_source.player_number] = body
		
		body.main_vars.other_vars.ability_overide = true
		body.reset_abilities.emit()
		
		_get_inputs())
	body_exited.connect(func(body):
		body.main_vars.other_vars.ability_overide = false
		players_present.erase(body)
		local_players_present.erase(body.player_source.player_number)
		
		_get_inputs())
	
	#Signals.player_ready.connect(func(info : Array):
		#if info[1] == false:
			#return)
		#var everyone_present = false
		#for player in GlobalScript.players:
			#if player[1] == false)

func _physics_process(_delta):
	if Input.is_action_just_pressed("P1_Interact") and local_players_present.keys().has(1):
		_make_ready(local_players_present.get(1))
	elif Input.is_action_just_pressed("P2_Interact") and local_players_present.keys().has(2):
		_make_ready(local_players_present.get(2))
	elif Input.is_action_just_pressed("P3_Interact") and local_players_present.keys().has(3):
		_make_ready(local_players_present.get(3))
	elif Input.is_action_just_pressed("P4_Interact") and local_players_present.keys().has(4):
		_make_ready(local_players_present.get(4))

func _make_ready(player : Player):
	#if !Networking.ready_players.get(player) == true:
		player._status_effect_update(true, TEST)
		Networking._send_data(player, true)

func _get_inputs():
	var text : String
	
	for player : Player in local_players_present.values():
		var input = player.inputs.get("Interact")
		var temp_array : Array = InputMap.action_get_events(input)
		
		var line_text : String
		
		for i in temp_array:
			if !str(i).contains("JoyPadButton"):
				var temp_text : String = str(i)
				temp_text = temp_text.split("(").get(1)
				temp_text = temp_text.split(")").get(0)
				
				line_text = str(line_text, " ", temp_text) if line_text.length() != 0 else temp_text
		
		text = str(text, line_text, "\n") if text.length() != 0 else str("[tornado][wave amp=50]", line_text, "\n")
	
	interaction_label.text = text
