extends Effect

const SPILL = preload("uid://biwyn4ai61hwm")

var modifier : float

#func _effect_ready():
	#var collision_shape = RectangleShape2D.new()
	#collision_shape.size = Vector2(108.0, 12.5)
	#area.get_child(0).shape = collision_shape

func _player_entered(_player : Player):
	if !active:
		return
	
	Signals.spawn_projectile.emit([SPILL, get_parent().position,0.0,0.0, ["Beans"]])
	#
	#
	#active = false
	#
	#interactable.sprite.play("spilled")
	#interactable.area.queue_free()
	#
	#modifier = (count / all_count)
	#
	#area.set_collision_mask_value(1, true)
	#area.body_entered.connect(_slip_player_entered)
	#var collision_shape : RectangleShape2D = area.get_child(0).shape
	#collision_shape.size.x *= 1.0 + modifier
	#
	#area.get_child(0).shape = collision_shape
	#
	#await get_tree().create_timer(0.1).timeout
	#
	#interactable.visible = true
	#
	#active = true
#
#func _slip_player_entered(player : Player):
	#if !active:
		#return
	#player.add_helper.emit(preload("uid://divido06nj2lw"), false, [2500, 100, 3])
