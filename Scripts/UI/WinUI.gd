extends MarginContainer

@export var center_point : Control
@export var sprite : AnimatedSprite2D
@export var main_ability : Label
@export var pass_ability : Label
@export var name_label : Label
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
	sprite.sprite_frames = player.player_source.sprite_frame
	sprite.play("walk")
	sprite.position = center_point.global_position
	var main_index = GlobalScript.MAIN_ABILITIES.values().find([player.player_source.main_ability])
	main_ability.text = GlobalScript.MAIN_ABILITIES.keys().get(main_index)
	var pass_index = GlobalScript.PASS_ABILITIES.values().find([player.player_source.passive_ability])
	pass_ability.text = GlobalScript.PASS_ABILITIES.keys().get(pass_index)
	name_label.text = player.player_source.player_name

func _return_to_lobby():
	await get_tree().create_timer(1).timeout
	anim_player.play("WinUI_Open")
