extends Effect

@onready var particles = $"../GPUParticles2D"
@onready var particles_2 = $"../GPUParticles2D2"

var wall_min_speed := 3000
var glass_min_speed := 2500

var second_hit = true

func _player_entered(player : Player):
	if player.current_state == player.States.ABILITY:
		if player.velocity.x > -wall_min_speed && player.velocity.x < wall_min_speed && interactable.wall_type == "Brick":
			return 
		elif player.velocity.x > -glass_min_speed && player.velocity.x < glass_min_speed && interactable.wall_type == "Glass":
			return 
		
		if second_hit == false && interactable.wall_type == "Brick" or interactable.wall_type != "Brick":
			Signals.shake_screen.emit(player.player_source.player_number, 0.2, 0.2, Vector2(player._get_sprite_rotation(), 0), 0.2)
			
			if player.velocity.x > 0:
				particles.rotation_degrees = -45
				particles_2.rotation_degrees = 225.0
			else:
				particles.rotation_degrees = 45
				particles_2.rotation_degrees = 135.0
			
			interactable.set_collision_layer_value(3, false)
			
			if interactable.wall_type != "Tape":
				particles.emitting = true
			particles_2.emitting = true
			
			
			
			var anim = str("broken_%s" % interactable.wall_type.to_lower())
			nodes.get("sprite").play(anim)
		else:
			second_hit = false
			player.start_ability.emit(preload("uid://64rhdyokmrk"), ["Fly"])
