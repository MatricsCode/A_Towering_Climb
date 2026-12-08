extends MarginContainer

@export_group("Create")
@export var host_button : HoverButton

@export_group("UI Groups")
@export var lobby_select_ui : Panel
@export var lobby_main_ui : VBoxContainer
@export var main_parent : Control

@export_group("Lobby Search")
@export var reload_lobbies_button : HoverButton
@export var lobby_search_field : LineEdit
@export var lobby_list : VBoxContainer

@export_group("Lobby Main")
@export var lobby_text : LineEdit
@export var leave_button : HoverButton

# Called when the node enters the scene tree for the first time.
func _ready():
	host_button.visible = false
	reload_lobbies_button.visible = false
	
	host_button.pressed.connect(_host_pressed)
	
	leave_button.pressed.connect(Networking._leave_lobby)
	
	reload_lobbies_button.pressed.connect(func() : 
		Signals.request_lobby_list.emit()
		lobby_search_field.text = "")
	
	lobby_search_field.text_changed.connect(_search_request)
	
	Signals.lobby_match_list.connect(_lobby_match_list)
	Signals.lobby_joined.connect(_joined_lobby)
	Signals.lobby_left.connect(_left_lobby)
	Signals.lobby_start_game.connect(_game_started)
	Signals.lobby_finished_game.connect(_game_stopped)

func _host_pressed():
	Signals.vignette.emit(0.5,0.25)
	main_parent.visible = false
	await get_tree().create_timer(0.5).timeout
	Networking._host_lobby()
func _join_lobby(lobby_id : String):
	Signals.vignette.emit(0.5,0.25)
	main_parent.visible = false
	await get_tree().create_timer(0.5).timeout
	
	var int_lobby_id := int(lobby_id)
	Steam.joinLobby(int_lobby_id)

func _lobby_match_list(lobbies : Array):
	for i in lobby_list.get_children():
		i.queue_free()
	
	for lobby in lobbies:
		var button = HoverButton.new()
		
		button.name = str(lobby)
		button.text = str(Steam.getLobbyData(lobby, "name"), " | ", Steam.getNumLobbyMembers(lobby))
		button.return_name = true
		
		button.returning_name.connect(_join_lobby)
		
		lobby_list.add_child(button)
		
		button.visible = false
		#button.disabled = true
func _search_request(new_text : String):
	#var lobby_id = new_text.substr(2,-1)
	
	if new_text == "":
		
		for i in lobby_list.get_children():
			i.visible = true
		
		return
	
	for button in lobby_list.get_children():
		if button.text.find(new_text) != -1:
			button.visible = true
		else:
			button.visible = false
	
	#for button in lobby_list.get_children():
		#if button.name.find(lobby_id) != -1 and lobby_id != null:
			#button.visible = true
		#else:
			#button.visible = false
	
	#if id_button.button_pressed:
		#for button in lobby_list.get_children():
			#if button.name.find(lobby_id) != -1 and lobby_id != null:
				#button.visible = true
			#else:
				#button.visible = false
	#
	#else:
		#for button in lobby_list.get_children():
			#if button.text.find(lobby_id) != -1:
				#button.visible = true
			#else:
				#button.visible = false

func _joined_lobby(lobby_id : int):
	lobby_select_ui.visible = false
	lobby_main_ui.visible = true
	var text = str(Steam.getLobbyData(lobby_id, "name"), "'s lobby | ", lobby_id)
	lobby_text.text = text
func _left_lobby(_lobby_id : int):
	
	
	lobby_select_ui.visible = true
	lobby_main_ui.visible = false

func _game_started():
	pass
func _game_stopped(_winner):
	main_parent.visible = false

func _physics_process(_delta):
	if GlobalScript.steam_connection == 2:
		host_button.disabled = true
		reload_lobbies_button.disabled = true
		$LobbyUI/LobbySelect/LobbiesSelector/ConnectionIndicator.visible = true
