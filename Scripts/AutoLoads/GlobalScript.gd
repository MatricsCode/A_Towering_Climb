extends Node

const MAIN_ABILITIES = {"Ram" : preload("uid://64rhdyokmrk"),
	"Climbers Hook" : preload("uid://d1orsl3fcwm7b"), "Punch" : preload("uid://dguxchtm12cvo"),
	"Sandwiches" : preload("uid://dm3jvtcmp62ii"), "Bean Throw" : preload("uid://43xq3swqbxdi")}
const PASS_ABILITIES = {"Glide" : preload("uid://cponxnrjprbnu"),
	"Utility Key" : preload("uid://cx4jckeql12mb"), "Eating Beans" : preload("uid://clix5xqay4du2"),
	"Bean Spill" : preload("uid://1pvjkp0rf4rn"), "Multi Jump" : preload("uid://t2ada3fb8vts"),
	"Banana Peel" : preload("uid://cwr65tthifp3p"), "Sabotage" : preload("uid://cawm3m03tc686")}

const SECRET_ABILITIES = {"Climber" : preload("uid://3q77j4jhdxa6"),
	"Climber 2" : preload("uid://3q77j4jhdxa6"), "Baker" : preload("uid://c4txelvibyrbp"),
	"Heinrich" : preload("uid://bs1ht27ylibk")}
const SPRITES = {"Climber" : preload("uid://c2turr7b108g7"),
	"Climber 2" : preload("uid://cfoxbudysmmgk"), "Baker" : preload("uid://bl7fd60qs8x7s"),
	"Heinrich" : preload("uid://chuyvy5hcxxdr")}
const THEMES = {"Climber" : preload("uid://bdjgx5pmdia66"),
	"Climber 2" : preload("uid://bn3yhpfpiel2i"), "Baker" : preload("uid://bvbtl0crw1lud"),
	"Heinrich" : preload("uid://c5yirep6kr13i")}

@export var button_hover : AudioStreamPlayer
@export var button_exited : AudioStreamPlayer
@export var button_pressed : AudioStreamPlayer

var peers : Array[int]

var players : Dictionary[int , Array]

var player_positions : Dictionary[Player, Vector2] = {}
var important_positions : Dictionary[Resource, Vector2] = {}
var level_height : float = 0.0

var debug := false
var can_debug := false

var debug_inputs_last := ""
var debug_inputs : String = ""
var debug_unlock := "DEBUG"

var paused : bool = false

var steam_connection := 0

var ability_count = 2

func _ready():
	Signals.start_anim_finished.connect(func(): can_debug = true)
	Signals.peer_joined.connect(func(ID : int): peers.append(ID))
	Signals.peer_left.connect(func(ID : int): peers.erase(ID))
	Signals.paused.connect(func(is_paused : bool): paused = is_paused)
	Signals.steam_status.connect(func(status): steam_connection = status)
	
	
	Signals.play_audio.connect(func(audio : int):
		if audio == 0:
			button_hover.play()
		elif audio == 1:
			button_exited.play()
		elif audio == 2:
			button_pressed.play())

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


#func _input(event):
	#var text = event.as_text()
	#
	#if text.length() > 1 or text == debug_inputs_last:
		#return
	#debug_inputs_last = text
	#debug_inputs = str(debug_inputs, text)
	#
	#if !debug_unlock.contains(debug_inputs):
		#debug_inputs_last = ""
		#debug_inputs = ""
		#return
	#elif debug_unlock == debug_inputs && can_debug:
		#debug = !debug
		#Signals.debug.emit(debug)








var peer_ID = 0
var user_ID = 0
var countdown_timer = 0.5
var max_abilitys = 3

#var all_player_abilitys = {
	#"Glide" = preload("res://Scripts/Player/Abilitys/glide.gd"),
	#"Sky_Lift_Key" = preload("res://Scripts/Player/Abilitys/skylift_key.gd"),
	#"Climbers_Hook" = preload("res://Scripts/Player/Abilitys/climbers_hook.gd"), 
	#"Drum_Key" = preload("res://Scripts/Player/Abilitys/drum_key.gd"),
	#"Ram" = preload("res://Scripts/Player/Abilitys/ram.gd"),
	#"Sandwich" = preload("res://Scripts/Player/Abilitys/sandwich.gd"),
	#"Can_Opener" = preload("res://Scripts/Player/Abilitys/bean_opener.gd"),
	#"Repair" = preload("res://Scripts/Player/Abilitys/repair.gd"),
	#"Punch" = preload("res://Scripts/Player/Abilitys/punch.gd"),
#}

## It is {"ID" : {"Position" : Vector2, "Costume" : 0, "Abilities" : {"Key" : Ability}}}
var player_attributes = {}

func reset_now():
	player_attributes.clear()
