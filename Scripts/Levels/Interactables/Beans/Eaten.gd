extends Effect

const SCRIPT : Script = preload("uid://clix5xqay4du2")

var reset_vars : Array

func _player_entered(player : Player):
	if !active:
		return
	
	player.start_ability.emit(SCRIPT, [])
	
	interactable.area.queue_free()
	interactable.sprite.queue_free()
	
	nodes.get("collected").emitting = true
	
	await nodes.get("collected").finished
	
	interactable.queue_free()
