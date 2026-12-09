extends Control

@export var main_UI : MarginContainer
@export var lobby_UI : MarginContainer
@export var settings_UI : MarginContainer

@export_category("loading UI")
@export var loading_UI : Control
@export var animation : AnimationPlayer
@export var timer : Timer
@export var loading_label : Label
@export var connection_label : Label

@export_group("Main UI")
@export var multiplayer_button : HoverButton
@export var localplayer_button : HoverButton
@export var settings_button : HoverButton
@export var quit_button : HoverButton

var loading = false

func _ready():
	main_UI.visible = true
	lobby_UI.visible = false
	settings_UI.visible = false
	loading_UI.visible = false
	
	multiplayer_button.grab_focus()
	
	multiplayer_button.pressed.connect(func(): 
		#print(OS.get_cmdline_args()[2])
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
	
	Signals.start_multiplayer.connect(func():
		animation.play("Start")
		loading = true
		await animation.animation_finished
		if loading:
			animation.play("Wiggle"))
	Signals.lobby_joined.connect(func(_lobby_ID : int):
		loading = false
		loading_UI.visible = false
		animation.stop())
	Signals.host_created.connect(func(_lobby_ID : int):
		loading = false
		loading_UI.visible = false
		animation.stop())
	Signals.steam_status.connect(func(status : int):
		if status == 2:
			connection_label.text = "No connection")
	
	timer.wait_time = 0.2
	timer.timeout.connect(func():
		if loading_label.text != "Loading...": loading_label.text = str(loading_label.text, ".")
		else: loading_label.text = "Loading")
	

func _return_to_settings():
	main_UI.visible = true
	lobby_UI.visible = false
	settings_UI.visible = false
