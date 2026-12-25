extends Node

const PLAYER = preload("uid://c2kbb3vdndd4g")
const LOBBY = preload("uid://cefq6hcwel7wc")
const CAMERA = preload("uid://n84h7ds41dm6")

var levels = [preload("uid://bb64cr50jmhs8")]  #preload("uid://cn8yrub2tv3vi")] 
#[preload("uid://bb64cr50jmhs8"),
#preload("uid://c04puj7j1jrp"),
#preload("uid://cn8yrub2tv3vi"),]

var lobby : Node2D
var level : Node2D
var camera : Node2D

func _ready():
	lobby = LOBBY.instantiate()
	add_child(lobby)
	
	Signals.lobby_start_game.connect(_level_select)
	Signals.lobby_finished_game.connect(func(_winner : Player):
		await Signals.vignette
		
		await get_tree().create_timer(1).timeout
		lobby = LOBBY.instantiate()
		add_child(lobby)
		level.queue_free())
	
	#Signals.add_player.connect(_spawn_players)

func _level_select():
	if level != null:
		level.queue_free()
	
	var level_number = levels[randi_range(0, levels.size()-1)]
	level = level_number.instantiate()
	
	Signals.vignette.emit(0.2, 1)
	
	await get_tree().create_timer(1).timeout
	
	add_child(level)
	
	Signals.start_anim_finished.emit()
	
	lobby.queue_free()
