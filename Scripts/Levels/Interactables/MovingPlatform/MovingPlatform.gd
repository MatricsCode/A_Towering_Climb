extends Interactable

var speed := 50
var path_follow : NodePath
var target : PathFollow2D
var alternate_paths : Array[PathFollow2D] = []

func _interactable_ready() -> void:
	position = data.get("Position")
	speed = data.get("Speed")
	path_follow = data.get("Target")
	target = get_parent().get_node(path_follow)
	
	var node_path : Array = data.get("AlternativePaths")
	
	for i in node_path:
		alternate_paths.append(get_parent().get_node(i))
	
	_stick_to_ground()

func _player_entered(player : Player):
	var trigger_effects = _check_abilities(player)
	
	for i in trigger_effects.keys():
		effects.get(i).set_process_mode(PROCESS_MODE_INHERIT)
		effects.get(i).count = trigger_effects.get(i)
		effects.get(i)._trigger(player)
