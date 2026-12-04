extends Effect

func _effect_ready():
	interactable.area.body_entered.connect(_no_ability_player_entered)

func _player_entered(_player : Player):
	if !active:
		return
	interactable.sprite.play("spilled")

func _no_ability_player_entered(player : Player):
	if !active:
		return
	player.add_helper.emit(preload("uid://divido06nj2lw"), [2500, 100, 3])
