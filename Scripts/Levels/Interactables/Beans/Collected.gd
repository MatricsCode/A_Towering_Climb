extends Effect

const BEAN_THROW = preload("uid://43xq3swqbxdi")

@export var collected_VFX : GPUParticles2D

func _player_entered(player : Player):
	collected_VFX.emitting = true
	player.start_ability.emit(BEAN_THROW, [1])
	
	if interactable.area != null:
		interactable.area.queue_free()
