extends Effect

const BEAN_THROW = preload("uid://43xq3swqbxdi")

@export var collected_VFX : GPUParticles2D

func _player_entered(player : Player):
	collected_VFX.emitting = true
	interactable._turn_invisible()
	player.start_ability.emit(BEAN_THROW, [1])
