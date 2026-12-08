extends Ability

const SANDWICH = preload("uid://b5yjcgursml8f")
const SANDWICH_IMAGE = preload("uid://c0ocgib5el88j")

var can_throw := false
var timer : Timer

func _ability_ready():
	timer = Timer.new()
	timer.wait_time = 5 
	timer.one_shot = true
	add_child(timer)
	
	can_throw = true
	particle_effects.ability_start.emit("Effects", "Sandwich Throw", [SANDWICH_IMAGE])
	
	timer.timeout.connect(func(): 
		can_throw = true
		particle_effects.ability_start.emit("Effects", "Sandwich Throw", [SANDWICH_IMAGE]))

func _physics_process(_delta):
	if Input.is_action_pressed(player.inputs.get("Ability")) && can_throw && !player.main_vars.other_vars.ability_overide:
		timer.start()
		can_throw = false
		player._status_effect_update(true)
		Signals.spawn_projectile.emit([SANDWICH,
			player.position, player._get_sprite_rotation(), 1500, [player.player_source]])
