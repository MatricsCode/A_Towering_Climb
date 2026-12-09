extends Control

@export var main_UI : MarginContainer
@export var lobby_UI : MarginContainer
@export var settings_UI : MarginContainer

@export_group("Main UI")
@export var multiplayer_button : HoverButton
@export var localplayer_button : HoverButton
@export var settings_button : HoverButton
@export var quit_button : HoverButton

func _ready():
	main_UI.visible = true
	lobby_UI.visible = false
	settings_UI.visible = false
	
	multiplayer_button.grab_focus()
	
	multiplayer_button.pressed.connect(func(): 
		print(OS.get_cmdline_args()[2])
		lobby_UI.visible = true
		lobby_UI.host_button.grab_focus()
		main_UI.visible = false
		Signals.respawn_buttons.emit())
	
	localplayer_button.pressed.connect(func(): pass)
	settings_button.pressed.connect(func():
		main_UI.visible = false
		lobby_UI.visible = false
		settings_UI.visible = true
		Signals.respawn_buttons.emit())
	quit_button.pressed.connect(get_tree().quit)
	
	DisplayServer.window_set_title("A Towerking Climb %s" % OS.get_cmdline_args()[2])

func _return_to_settings():
	main_UI.visible = true
	lobby_UI.visible = false
	settings_UI.visible = false
