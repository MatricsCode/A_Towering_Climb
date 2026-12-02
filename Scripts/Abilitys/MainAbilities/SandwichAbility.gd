extends Ability

const SANDWICH = preload("uid://b5yjcgursml8f")
const IMAGE = preload("uid://cjg64eyyotllh")

var can_throw := false
var timer : Timer

func _ability_ready():
	timer = Timer.new()
	timer.wait_time = 5
	add_child(timer)
	timer.timeout.connect(func(): 
		can_throw = true
		player._status_effect_update(true, IMAGE))
	timer.start()

func _physics_process(_delta):
	if Input.is_action_pressed(player.inputs.get("Ability")) && can_throw:
		timer.start()
		can_throw = false
		player._status_effect_update(true)
		Signals.spawn_projectile.emit([SANDWICH,
			player.position, player._get_sprite_rotation(), 1500, [player.player_source]])
