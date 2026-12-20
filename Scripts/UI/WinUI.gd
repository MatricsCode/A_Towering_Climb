extends MarginContainer

@export var center_point : Control
@export var sprite : AnimatedSprite2D
@export var name_label : Label
@export var main_vbox : VBoxContainer
@export var continue_button : HoverButton
@export var anim_player : AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready():
	sprite.position = center_point.position
	visible = false
	Signals.lobby_finished_game.connect(_winner)
	Signals.lobby_return_to_lobby.connect(_return_to_lobby)
	continue_button.pressed.connect(func():
		anim_player.play("WinUI_Close")
		Signals.paused.emit(false)
		continue_button.release_focus())

func _physics_process(_delta):
	sprite.position = center_point.global_position

func _winner(player : Player):
	for i in main_vbox.get_children():
		i.queue_free()
	
	sprite.sprite_frames = player.player_source.sprite_frame
	sprite.play("walk")
	sprite.position = center_point.global_position
	print(GlobalScript.MAIN_ABILITIES.values())
	print(player.player_source.main_ability)
	var main_index = GlobalScript.MAIN_ABILITIES.values().find(player.player_source.main_ability)
	var string = str("Main Ability: ",  GlobalScript.MAIN_ABILITIES.keys().get(main_index))
	_add_ability_label(string)
	
	for ability in player.player_source.passive_abilities:
		var pass_index = GlobalScript.PASS_ABILITIES.values().find(ability)
		var pass_string = str("Passive Ability : ", GlobalScript.PASS_ABILITIES.keys().get(pass_index))
		_add_ability_label(pass_string)
	name_label.text = player.player_source.player_name

func _return_to_lobby():
	await get_tree().create_timer(1).timeout
	anim_player.play("WinUI_Open")

func _add_ability_label(text : String):
	var label = Label.new()
	main_vbox.add_child(label)
	label.text = text
	
	continue_button.move_to_front()
