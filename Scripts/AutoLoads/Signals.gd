extends Node2D

# These are the basic Steam Signals, required for creating, entering and exiting a lobby:
# They also set the lobby ID in "Networking"

## This signal is emitted on game start and tells the rest of the game the status of steam
## 0 is everything ok, 1 is something went wrong, 
## 2 is no connection (probably Steam is offline), 3 is Steam is outdated
@warning_ignore("unused_signal") signal steam_status(status)
## This signal is emitted when you want to create or join a lobby
@warning_ignore("unused_signal") signal start_multiplayer()
## This signal is emitted once a Lobby is created and contains the coresponding lobbies ID
@warning_ignore("unused_signal") signal host_created(lobby_id : int)
## This signal is emitted once your peer joins a lobby (also emitted when a lobby is created)
## and contains the coresponding lobbies ID
@warning_ignore("unused_signal") signal lobby_joined(lobby_id : int)
## This signal is emitted once your peer leaves a lobby (Not being emitted yet)
## and contains the coresponding lobbies ID
@warning_ignore("unused_signal") signal lobby_left(lobby_id : int)

# These are more localised signals, for main actions which happen inside a lobby,
# Like the game starting (loading the level), the game finishing and the game returning to the lobby level
## This signal is emitted once every player has readied up! It loads the level and despawns the lobby scene
@warning_ignore("unused_signal") signal lobby_start_game()
## This signal is emitted once one player has reached the flagpole
@warning_ignore("unused_signal") signal lobby_finished_game(winner : int)
## This signal is emitted once 
@warning_ignore("unused_signal") signal lobby_return_to_lobby()

@warning_ignore("unused_signal") signal peer_left(ID : int)
@warning_ignore("unused_signal") signal peer_joined(ID : int)
@warning_ignore("unused_signal") signal peer_waiting(ID : int)

## Data is an array, consisting of the steam ID ([0]) and the player number ([1])
@warning_ignore("unused_signal") signal add_player(data : Array)
@warning_ignore("unused_signal") signal player_created(player : Player)
@warning_ignore("unused_signal") signal player_deleted(player : Player)
@warning_ignore("unused_signal") signal player_ready(info : Array)

@warning_ignore("unused_signal") signal lobby_match_list(lobbies : Array)
@warning_ignore("unused_signal") signal request_lobby_list()

@warning_ignore("unused_signal") signal start_camera_zoom_finished()
@warning_ignore("unused_signal") signal start_anim_finished()

## Data must be comprised out of 5 parts
## Part 1 is the projectile scene itself
## Part 2 is the position
## Part 3 is the direction in which the projectile travels
## part 4 is the horizonal speed at which the projectile travels
## Part 5 is extra data (which is also stored in an array)
@warning_ignore("unused_signal") signal spawn_projectile(data : Array)


@warning_ignore("unused_signal") signal vignette(trans_time : float, wait_time : float)
@warning_ignore("unused_signal") signal camera_zoom(camera : int, zoom_level : float, time : float)
@warning_ignore("unused_signal") signal text_popup(text : String, text_position : Vector2)
@warning_ignore("unused_signal") signal respawn_buttons()

@warning_ignore("unused_signal") signal shake_screen(player : int, intensity : float, duration : float, direction : Vector2, recession : float)

## 0 is button entered, 1 is button exited, 2 is button pressed
@warning_ignore("unused_signal") signal play_audio(audio : int)

@warning_ignore("unused_signal") signal paused(is_paused : bool)
@warning_ignore("unused_signal") signal debug(is_debug : bool)
