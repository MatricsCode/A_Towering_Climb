extends Node

const LOBBY_TYPE := Steam.LobbyType.LOBBY_TYPE_PUBLIC
const MAX_PLAYERS := 4

var current_lobby := -1

var peer : MultiplayerPeer

var host := false

var ready_players : Dictionary[Player, bool]

var local_spawned_players := []

var is_playing := false

var all_peers : Array[int] = []
var peer_count : int = 0

func _ready():
	Signals.request_lobby_list.connect(_request_lobby_list)
	Signals.lobby_start_game.connect(func(): 
		Steam.setLobbyJoinable(current_lobby, false)
		is_playing = true)
	Signals.player_ready.connect(func(info : Array):
		ready_players[info[0]] = info[1]
		var all_ready := true
		
		var total_players := 0
		
		for player_array in GlobalScript.players.values():
			total_players = player_array.size()
		
		if ready_players.size() < total_players:
			return
		
		for i in ready_players.keys():
			if ready_players[i] == false:
				all_ready = false
		
		if all_ready:
			_start_game.rpc())
	Signals.lobby_finished_game.connect(func(_body):
		ready_players.clear()
		is_playing = false)
	
	var initialize_response: Dictionary = Steam.steamInitEx()
	Signals.steam_status.emit(initialize_response.get("status"))
	
	Steam.initRelayNetworkAccess()
	
	Steam.lobby_created.connect(_on_lobby_created)
	Steam.lobby_joined.connect(_on_lobby_joined)
	Steam.join_requested.connect(_on_join_request)
	Steam.lobby_match_list.connect(func(lobbies : Array) : Signals.lobby_match_list.emit(lobbies))
	#Steam.lobby_chat_update.connect(_lobby_message_recieved)
	
	_request_lobby_list()

func _physics_process(_delta):
	Steam.run_callbacks()
	_player_inputs()
	
	if current_lobby != -1 && peer_count != Steam.getNumLobbyMembers(current_lobby):
		for i in Steam.getNumLobbyMembers(current_lobby):
			if !all_peers.has(Steam.getLobbyMemberByIndex(current_lobby, i)):
				_spawn_player.rpc(1, Steam.getLobbyMemberByIndex(current_lobby, i))
		
		all_peers.clear()
		peer_count = Steam.getNumLobbyMembers(current_lobby)
		
		for i in Steam.getNumLobbyMembers(current_lobby):
			all_peers.append(Steam.getLobbyMemberByIndex(current_lobby, i))
	
	if Input.is_action_just_pressed("Dev1"):
		for i in Steam.getNumLobbyMembers(current_lobby): 
			print(Steam.getLobbyMemberByIndex(current_lobby, i))
	elif Input.is_action_just_released("Dev1"):
		print("----")

func _host_lobby():
	host = true
	Steam.createLobby(LOBBY_TYPE, MAX_PLAYERS)

func _on_lobby_created(connected : int, lobby_id : int) -> void:
	if connected == Steam.RESULT_OK:
		peer = SteamMultiplayerPeer.new()
		peer.server_relay = true
		peer.create_host()
		multiplayer.multiplayer_peer = peer
		Signals.host_created.emit(lobby_id)
		current_lobby = lobby_id
		
		## Thank you Cloveian for reminding me of this :D
		Steam.setLobbyData(lobby_id, "name", Steam.getPersonaName())
		Steam.setLobbyJoinable(lobby_id, true)
	elif connected == Steam.RESULT_NO_CONNECTION:
		Signals.steam_status.emit(2)
		#peer = SteamMultiplayerPeer.new()
		#peer.server_relay = true
		#peer.create_host()
		
		
		multiplayer.multiplayer_peer = peer
		Signals.host_created.emit(lobby_id)
		current_lobby = lobby_id
		
		Signals.lobby_joined.emit(lobby_id)

func _on_lobby_joined(lobby_id : int, _permissions : int, _locked : bool, response : int) -> void:
	if response == Steam.CHAT_ROOM_ENTER_RESPONSE_SUCCESS:
		
		Signals.lobby_joined.emit(lobby_id)
		
		if Steam.getLobbyOwner(lobby_id) != Steam.getSteamID():
			peer = SteamMultiplayerPeer.new()
			peer.server_relay = true
			peer.create_client(Steam.getLobbyOwner(lobby_id))
			multiplayer.multiplayer_peer = peer
			current_lobby = lobby_id
func _on_join_request(lobby_id : int, _steam_id : int) -> void:
	Steam.joinLobby(lobby_id)

func _leave_lobby():
	peer.close()
	Signals.lobby_left.emit(current_lobby)
	Steam.leaveLobby(current_lobby)
	current_lobby = -1

func _request_lobby_list():
	Steam.addRequestLobbyListDistanceFilter(Steam.LOBBY_DISTANCE_FILTER_WORLDWIDE)
	Steam.requestLobbyList()


#func _check_peers(_ID):
	#if host:
		#Steam.getLobbyData(current_lobby, "peers")

#func _lobby_message_recieved(_lobby_id: int, changed_id: int, _making_change_id: int, chat_state: int):
	#if chat_state == Steam.ChatMemberStateChange.CHAT_MEMBER_STATE_CHANGE_ENTERED and host:
		#_peer_joined.rpc(changed_id)
	#elif chat_state == Steam.ChatMemberStateChange.CHAT_MEMBER_STATE_CHANGE_LEFT and host:
		#_peer_left.rpc(changed_id)

func _player_inputs():
	if Input.is_action_just_pressed("P1_Ability") && !local_spawned_players.has(1) && !is_playing:
		_spawn_player.rpc(1, Steam.getSteamID())
	elif Input.is_action_just_pressed("P2_Ability") && !local_spawned_players.has(2) && !is_playing:
		_spawn_player.rpc(2, Steam.getSteamID())
	elif Input.is_action_just_pressed("P3_Ability") && !local_spawned_players.has(3) && !is_playing:
		_spawn_player.rpc(3, Steam.getSteamID())
	elif Input.is_action_just_pressed("P4_Ability") && !local_spawned_players.has(4) && !is_playing:
		_spawn_player.rpc(4, Steam.getSteamID())

func _send_data(player : Player, is_ready : bool):
	_send_data_rpc.rpc(player, is_ready)

@rpc("any_peer", "call_local", "reliable") func _spawn_player(input_number, steam_ID):
	prints(input_number, steam_ID)
	if steam_ID == Steam.getSteamID():
		local_spawned_players.append(input_number)
	Signals.add_player.emit([steam_ID, input_number])
@rpc("authority", "call_local", "reliable") func _start_game():
	Signals.lobby_start_game.emit()
@rpc("authority", "call_local", "reliable") func _peer_joined(ID : int):
	Signals.peer_joined.emit(ID)
@rpc("authority", "call_local", "reliable") func _peer_left(ID : int):
	Signals.peer_left.emit(ID)
@rpc("any_peer", "call_local", "reliable") func _send_data_rpc(player : Player, is_ready : bool):
	Signals.player_ready.emit([player, is_ready, player.player_source])
