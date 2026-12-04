extends Effect

const BEAN_THROW = preload("uid://43xq3swqbxdi")

@export var interact_label : Label

func _player_entered(player : Player):
	player.start_ability.emit(BEAN_THROW, [1])
	interactable.queue_free()
func _player_exited(player : Player):
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	print("Collecting Works")
