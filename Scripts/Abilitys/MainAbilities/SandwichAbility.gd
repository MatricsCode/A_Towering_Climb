extends Ability

const SANDWICH = preload("uid://b5yjcgursml8f")

func _physics_process(delta):
	if Input.is_action_pressed(player.inputs.get("Ability")):
		Signals.spawn_projectile.emit([SANDWICH, 
			player.position, player._get_sprite_rotation(), 500, [player.player_source]])
