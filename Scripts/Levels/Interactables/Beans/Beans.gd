extends Interactable

@export var collected_VFX : GPUParticles2D

func _interactable_ready():
	area.set_collision_layer_value(1,false)
	_stick_to_ground()

func _player_entered(player : Player):
	var temp = _check_for_duplicates(_check_abilities(player))
	
	var trigger_effects : Array[int] = temp[1]
	var duplicates : Dictionary[int, int] = temp[1]
	
	#for i in duplicates.keys():
		#get_child(i).

func _turn_invisible():
	area.set_collision_mask_value(1,false)
	visible = false
