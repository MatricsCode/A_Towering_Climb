extends Effect

const SCRIPT : Script = preload("uid://clix5xqay4du2")
const STAT_CHANGER = preload("uid://cqisc4w6kowuw")


var reset_vars : Array

func _player_entered(player : Player):
	if !active:
		return
	
	player.start_ability.emit(SCRIPT, [])
	
	nodes.get("collected").emitting = true
	
	if count >= all_count && count != 0:
		interactable.sprite.visible = false
	
	await nodes.get("collected").finished
	
	if count >= all_count && count != 0:
		interactable.queue_free()
	
