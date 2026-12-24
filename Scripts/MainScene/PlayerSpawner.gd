extends MultiplayerSpawner

const PLAYER = preload("uid://c2kbb3vdndd4g")

func _ready():
	spawn_function = _spawn_player
	Signals.add_player.connect(spawn)

func _spawn_player(data : Array):
	#push_error("Current lead is in the _spawn_players function of the player spawner.")
	#
	var player_source = PlayerSource.new()
	
	var text = str(Steam.getPersonaName(), "_", data[1]) if data[1] != 1 else str(Steam.getPersonaName())
	
	player_source.player_name = text
	player_source.player_number = data[1]
	
	player_source.main_ability = GlobalScript.MAIN_ABILITIES.get("Ram")
	
	for i in GlobalScript.ability_count:
		player_source.passive_abilities.append(GlobalScript.PASS_ABILITIES.get("Glide"))
	player_source.secret_ability = GlobalScript.SECRET_ABILITIES.get("Climber")
	
	player_source.slider_theme = GlobalScript.THEMES.get("Climber")
	player_source.sprite_frame = GlobalScript.SPRITES.get("Climber")
	player_source.steam_ID = data.get(0)
	
	var player = PLAYER.instantiate()
	player.player_source = player_source
	
	player.position.y = -250
	if !GlobalScript.players.has(Steam.getSteamID()):
		GlobalScript.players[Steam.getSteamID()] = []
	
	if !GlobalScript.players.get(Steam.getSteamID()).has(player):
		GlobalScript.players.get(Steam.getSteamID()).append(player)
	
	Signals.player_created.emit(player)
	
	return player
