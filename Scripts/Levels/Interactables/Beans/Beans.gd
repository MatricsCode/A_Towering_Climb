extends Interactable

@export var collected_VFX : GPUParticles2D

func _interactable_ready() -> void:
	position = data.get("Position")
	area.set_collision_layer_value(1,false)
	sprite.material.set_shader_parameter("offset", randi_range(-100,100))
	_stick_to_ground()

func _player_entered(player : Player):
	var trigger_effects : Dictionary[int, int] = _check_abilities(player)
	
	for i in trigger_effects.keys():
		effects.get(i).active = true
		effects.get(i).all_count = trigger_effects.size()
		effects.get(i).count = trigger_effects.get(i)
		effects.get(i).set_process_mode(PROCESS_MODE_INHERIT)
	
	if trigger_effects.keys().find(1) == -1:
		print("Is deleting")
		collected_VFX.finished.connect(queue_free)

func _turn_invisible():
	area.set_collision_mask_value(1,false)
	visible = false
