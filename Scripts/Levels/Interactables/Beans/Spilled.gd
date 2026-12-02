extends Effect

const BEANSLIP_HELPER = preload("uid://divido06nj2lw")

func _effect_ready():
	nodes.get("sprite").play("spilled")
	interactable.area.body_entered.connect(_no_ability_player_entered)

func _player_entered(_player : Player):
	interactable.sprite.play("spilled")

func _no_ability_player_entered(player : Player):
	player.add_helper.emit(BEANSLIP_HELPER)
