extends Interactable

@export var collected_VFX : GPUParticles2D

func _interactable_ready():
	area.set_collision_layer_value(1,false)
	_stick_to_ground()

func _player_entered(player : Player):
	var effect_amount = _check_abilities(player)
	
	if effect_amount < 10:
		var effect = effects.get(effect_amount)
		effect.set_process_mode(PROCESS_MODE_INHERIT)
		effect.active = true

func _turn_invisible():
	area.set_collision_mask_value(1,false)
	visible = false
