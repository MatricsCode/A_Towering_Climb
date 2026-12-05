extends Effect

@export var area : Area2D

func _effect_ready():
	area.position = interactable.position

func _player_entered(_player : Player):
	if !active:
		return
	
	active = false
	
	interactable.sprite.play("spilled")
	interactable.area.queue_free()
	
	area.set_collision_mask_value(1, true)
	area.body_entered.connect(_slip_player_entered)
	
	await get_tree().create_timer(0.1).timeout
	
	active = true

func _slip_player_entered(player : Player):
	if !active:
		return
	player.add_helper.emit(preload("uid://divido06nj2lw"), [2500, 100, 3])
